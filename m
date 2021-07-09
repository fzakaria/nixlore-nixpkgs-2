From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_psi-plus:_Add_=E2=80=9Cunclechu=E2=80=9D_to_the?= =?utf-8?q?_list_of_maintainers?=
Date: Fri, 09 Jul 2021 23:49:13 +0000
Message-ID: <129795.rc667257464@nixpkgs.nixlore.dev>
In-Reply-To: <129795.rc667248460@nixpkgs.nixlore.dev>
References: <129795@nixpkgs.nixlore.dev> <129795.rc667248460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129795#discussion_r667257464
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10868,6 +10868,16 @@
>      githubId = 1607770;
>      name = "Ulrik Strid";
>    };
> +  unclechu = {

@SuperSandro2000 to clarify, it is alphabetically sorted on the top-level. It goes after `ulrikstrid`.

To make sure I don’t mess up I put my entry after last entry that start with `u`, selected all entries that are starting with `u` and applied this command in vim:
``` viml
'<,'>!perl -E '@o=(); while (<>) { if (/^  };/) { push @o, $x.$_; $x=""; } else { $x.=$_ } }; print join "", sort @o' 2>&1
```
