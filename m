From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: changes for #140281
Date: Sun, 24 Oct 2021 13:03:47 +0000
Message-ID: <141100.c950321897@nixpkgs.nixlore.dev>
In-Reply-To: <141100@nixpkgs.nixlore.dev>
References: <141100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141100#issuecomment-950321897
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You won't be able to use the hardened kernel, but I *think* this is also used by the hardened profile. However, please note that the hardened profile probably does more than you'd expect, so please keep in mind the comment at the top: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/hardened.nix#L1-L7
