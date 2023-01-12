From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Thu, 12 Jan 2023 19:44:28 +0000
Message-ID: <208685.rc1068568044@nixpkgs.nixlore.dev>
In-Reply-To: <208685.rc1068281688@nixpkgs.nixlore.dev>
References: <208685@nixpkgs.nixlore.dev> <208685.rc1068281688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1068568044
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +        isAarch64
> +        isPower64
> +      ];
> +    */
> +
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];
> +    homepage = "http://lists.infradead.org/mailman/listinfo/ath9k_htc_fw";
> +    downloadPage = "https://github.com/qca/open-ath9k-htc-firmware";

Well, during the years the project was actively adding features that was where people met to collaborate.
