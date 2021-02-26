From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.google-auth: add missing dependency on six
Date: Fri, 26 Feb 2021 02:56:02 +0000
Message-ID: <114384.c786375783@nixpkgs.nixlore.dev>
In-Reply-To: <114384@nixpkgs.nixlore.dev>
References: <114384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114384#issuecomment-786375783
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the dependency is missing when tests are disabled.

Review: I haven't built all depending packages, but googl-auth still builds with this PR.
