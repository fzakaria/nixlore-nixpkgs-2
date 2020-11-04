From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlc: init at 3.9
Date: Wed, 04 Nov 2020 09:26:13 +0000
Message-ID: <102670.rc517204190@nixpkgs.nixlore.dev>
In-Reply-To: <102670.rc517015587@nixpkgs.nixlore.dev>
References: <102670@nixpkgs.nixlore.dev> <102670.rc517015587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102670#discussion_r517204190
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/mlc/default.nix b/pkgs/tools/system/mlc/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://software.intel.com/content/www/us/en/develop/articles/intelr-memory-latency-checker.html";
> +    description = "Intel Memory Latency Checker";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ basvandijk ];
> +    platforms = with lib.platforms; linux;
> +  };

Done.  Thanks.
