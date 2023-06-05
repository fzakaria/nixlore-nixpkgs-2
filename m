From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 05 Jun 2023 06:35:04 +0000
Message-ID: <224366.rc1217583751@nixpkgs.nixlore.dev>
In-Reply-To: <224366.patch.7fa321470335@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev> <224366.patch.7fa321470335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#discussion_r1217583751
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -1,68 +1,58 @@
> [...]
> +  # first, there might be a better way of doing this? But it works
> +  ankiSrc = fetchFromGitHub {
> +    owner = "ankitects";
> +    repo = "anki";
> +    rev = "2.1.60";
> +    hash = "sha256-hNrf6asxF7r7QK2XO150yiRjyHAYKN8OFCFYX0SAiwA=";
>      fetchSubmodules = true;
>    };

Could you add reasoning for why this is pinned rather than just taking `anki.src`?
