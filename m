From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add note about how to commit new maintainers-list.nix entry
Date: Sun, 20 Aug 2023 02:09:47 +0000
Message-ID: <248013.rc1299288932@nixpkgs.nixlore.dev>
In-Reply-To: <248013.rc1299270253@nixpkgs.nixlore.dev>
References: <248013@nixpkgs.nixlore.dev> <248013.rc1299270253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248013#discussion_r1299288932
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -37,6 +37,8 @@ Below is a short excerpt of some points in there:
> 
>      The old config generation system used impure shell scripts and could break in specific circumstances (see #1234).
> 
> +  If you add yourself as maintainer, use `maintainers: add <handle>` as commit message ([see also](https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers) and as a seperate commit.

This is the most common scenario: a newcomer adding a package.
But point taken, I will update this.
