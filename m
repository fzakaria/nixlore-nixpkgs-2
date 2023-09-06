From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Wed, 06 Sep 2023 04:03:56 +0000
Message-ID: <239378.rc1316694267@nixpkgs.nixlore.dev>
In-Reply-To: <239378.rc1315216207@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev> <239378.rc1315216207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1316694267
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/yandexcloud-cli/default.nix b/pkgs/tools/admin/yandexcloud-cli/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +      --add-flags container \
> +      --add-flags docker-credential
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    inherit sources;

Understood.
