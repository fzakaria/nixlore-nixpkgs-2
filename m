From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian fails to open URLs
Date: Tue, 14 Sep 2021 18:23:05 +0000
Message-ID: <137871.c919405133@nixpkgs.nixlore.dev>
In-Reply-To: <137871@nixpkgs.nixlore.dev>
References: <137871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137871#issuecomment-919405133
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this is caused by https://github.com/NixOS/nixpkgs/issues/29064, and generally any nix-installed program execing a system program will have similar issues? Yikes..
