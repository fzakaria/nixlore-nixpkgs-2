From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Thu, 06 Apr 2023 23:25:47 +0000
Message-ID: <221229.rc1160331265@nixpkgs.nixlore.dev>
In-Reply-To: <221229.patch.5451b89b28b7@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.patch.5451b89b28b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1160331265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -11,7 +10,8 @@ python3.pkgs.buildPythonApplication rec {
>      owner = "ankicommunity";
>      repo = "anki-sync-server";
>      rev = version;
> -    sha256 = "196xhd6vzp1ncr3ahz0bv0gp1ap2s37j8v48dwmvaywzayakqdab";
> +    hash = "sha256-RXrdJGJ+HMSpDGQBuVPPqsh3+uwAgE6f7ZJ0yFRMI8I=";
> +    fetchSubmodules = true;

2.4.0 no longer requires submodules https://github.com/ankicommunity/anki-sync-server/tree/v2.4.0
