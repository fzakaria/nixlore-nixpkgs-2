From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: 1.11.3 -> 1.12.2
Date: Mon, 30 Jan 2023 19:27:02 +0000
Message-ID: <213489.rc1091053424@nixpkgs.nixlore.dev>
In-Reply-To: <213489.patch.a7d112b30a36@nixpkgs.nixlore.dev>
References: <213489@nixpkgs.nixlore.dev> <213489.patch.a7d112b30a36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213489#discussion_r1091053424
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -230,6 +230,13 @@ in
>            ${pkg}/bin/paperless-ngx migrate
>            echo ${pkg} > "$versionFile"
>          fi
> +
> +        # Reindex once after 1.12.x upgrade
> +        if [[ -f "${cfg.dataDir}/.1_12_document_reindex" ]]: then
> +          echo "Reindixing documents once, required after the 1.12.x upgrade"

Reind**e**xing
