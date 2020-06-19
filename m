From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicode: 2.6 -> 2.7
Date: Fri, 19 Jun 2020 15:04:54 +0000
Message-ID: <91097.r434149282@nixpkgs.nixlore.dev>
In-Reply-To: <91097@nixpkgs.nixlore.dev>
References: <91097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91097#pullrequestreview-434149282
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw that the upstream project also has man pages, perhaps this version bump is a good excuse/occasion to add them as well using the `installManPage` command provided by the `installShellFiles` hook?

Since upstream also has a changelog for this version, it would be nice to add it to the commit message as well:

https://github.com/garabik/unicode/releases/tag/v2.7
