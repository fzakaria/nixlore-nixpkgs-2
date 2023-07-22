From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/typesense: init at 0.24.1
Date: Sat, 22 Jul 2023 14:20:04 +0000
Message-ID: <244233.rc1271302364@nixpkgs.nixlore.dev>
In-Reply-To: <244233.rc1271299439@nixpkgs.nixlore.dev>
References: <244233@nixpkgs.nixlore.dev> <244233.rc1271299439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244233#discussion_r1271302364
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/typesense/default.nix b/pkgs/servers/search/typesense/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    updateScript = ./update.sh;
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://typesense.org";
> +    description = "Typesense is a fast, typo-tolerant search engine for building delightful search experiences.";
> +    license = licenses.gpl3;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

Good idea, will do!
