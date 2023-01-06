From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware: init at 1.4.0
Date: Fri, 06 Jan 2023 23:56:27 +0000
Message-ID: <208685.rc1063890876@nixpkgs.nixlore.dev>
In-Reply-To: <208685.rc1063668331@nixpkgs.nixlore.dev>
References: <208685@nixpkgs.nixlore.dev> <208685.rc1063668331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1063890876
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dt $out/lib/firmware/ath9k_htc/ target_firmware/*.fw
> +    runHook postInstall
> +  '';
> +
> +  meta = {

Done.
