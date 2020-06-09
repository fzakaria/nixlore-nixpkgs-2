From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php --ini has unexpected output when built with xml extension
Date: Tue, 09 Jun 2020 13:15:10 +0000
Message-ID: <89913.c641286070@nixpkgs.nixlore.dev>
In-Reply-To: <89913@nixpkgs.nixlore.dev>
References: <89913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89913#issuecomment-641286070
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could remove `php.extensions.xml`.

But the goal was to have it as a separate package as well. But it turned out to be harder than expected.

But until we manage to separate it out correctly we may want to remove it from `php.exensions`.
