From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ferretdb: init
Date: Sat, 14 Oct 2023 22:51:36 +0000
Message-ID: <231138.rc1359668145@nixpkgs.nixlore.dev>
In-Reply-To: <231138.patch.c04320d9bf9c@nixpkgs.nixlore.dev>
References: <231138@nixpkgs.nixlore.dev> <231138.patch.c04320d9bf9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231138#discussion_r1359668145
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -901,3 +902,4 @@ in {
>    zrepl = handleTest ./zrepl.nix {};
>    zsh-history = handleTest ./zsh-history.nix {};
>  }
> +

there should only be one trailing newline
