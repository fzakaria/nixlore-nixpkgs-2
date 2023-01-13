From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Fri, 13 Jan 2023 12:58:48 +0000
Message-ID: <208685.rc1069413307@nixpkgs.nixlore.dev>
In-Reply-To: <208685.rc1068281688@nixpkgs.nixlore.dev>
References: <208685@nixpkgs.nixlore.dev> <208685.rc1068281688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1069413307
X-GitHub-Login: SuperSandro2000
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

No question but it is not a homepage. A homepage is a website where I can find more information about the software and a general overview about everything. For this software the github page acts more as a homepage.
