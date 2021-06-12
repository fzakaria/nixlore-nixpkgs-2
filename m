From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.ambee: don't re-distribute package
Date: Sat, 12 Jun 2021 15:43:12 +0000
Message-ID: <126678.c860070523@nixpkgs.nixlore.dev>
In-Reply-To: <126678@nixpkgs.nixlore.dev>
References: <126678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126678#issuecomment-860070523
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This incorrectly marks fixing #126677.
> 
> #126677 requests removal.

I disagree, you requested nixpkgs not to re-distribute the package. This change makes the package build only on the end-user machine.
