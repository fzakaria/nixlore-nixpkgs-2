From: "dmytrokyrychuk" <dmytrokyrychuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fishnet: init
Date: Sat, 28 Oct 2023 12:33:26 +0000
Message-ID: <209181.rc1375248116@nixpkgs.nixlore.dev>
In-Reply-To: <209181.patch.149f03606395@nixpkgs.nixlore.dev>
References: <209181@nixpkgs.nixlore.dev> <209181.patch.149f03606395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209181#discussion_r1375248116
X-GitHub-Login: dmytrokyrychuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10516,6 +10516,12 @@
>      githubId = 72201;
>      name = "Ole Jørgen Brønner";
>    };
> +  oliviermarty = {

This must be done in a separate commit, as per [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

> When adding yourself as maintainer, in the same pull request, make a separate commit with the message `maintainers: add <handle>`. Add the commit before those making changes to the package or module
