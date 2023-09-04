From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Mon, 04 Sep 2023 22:15:09 +0000
Message-ID: <239378.rc1315215950@nixpkgs.nixlore.dev>
In-Reply-To: <239378@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1315215950
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/yandexcloud-cli/default.nix b/pkgs/tools/admin/yandexcloud-cli/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  };
> +
> +  storageURL = "https://storage.yandexcloud.net/yandexcloud-yc/release";
> +
> +  fetchSource = system: hash:
> +    let
> +      throwSystem = throw "Unsupported system: ${system}";
> +      platform = lib.systems.elaborate system;

I should say this function looks too mysterious to me  and I never have seen it before.
(And it appears only 8 times in Nixpkgs.)

I will think on it.
