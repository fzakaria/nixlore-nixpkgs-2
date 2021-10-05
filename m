From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autosuspend: init at 4.0.0
Date: Tue, 05 Oct 2021 04:45:48 +0000
Message-ID: <140532.rc721884010@nixpkgs.nixlore.dev>
In-Reply-To: <140532.patch.9e7be48e4018@nixpkgs.nixlore.dev>
References: <140532@nixpkgs.nixlore.dev> <140532.patch.9e7be48e4018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140532#discussion_r721884010
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/autosuspend/default.nix b/pkgs/os-specific/linux/autosuspend/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  disabledTests = [ "test_smoke" "test_multiple_sessions" ];
> +
> +  doCheck = true;
> +
> +  meta = with lib ; {
> +    description = "periodically suspends a system on inactivity and wakes it up again automatically in case it is needed";
> +    homepage = "https://autosuspend.readthedocs.io";
> +    license = licenses.gpl2;

gpl2Only or gpl2Plus?
