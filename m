From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colorized-logs: init at 2.6
Date: Tue, 19 Sep 2023 03:06:28 +0000
Message-ID: <255975.rc1329515324@nixpkgs.nixlore.dev>
In-Reply-To: <255975.rc1329331063@nixpkgs.nixlore.dev>
References: <255975@nixpkgs.nixlore.dev> <255975.rc1329331063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255975#discussion_r1329515324
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colorized-logs/package.nix b/pkgs/by-name/co/colorized-logs/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = {
> +    description = "Tools for logs with ANSI color";
> +    homepage = "https://github.com/${owner}/${pname}";
> +    changelog = "https://github.com/${owner}/${pname}/blob/v${version}/ChangeLog";
> +    license = with lib.licenses; [ mit ];
> +    maintainers = with lib.maintainers; [ CobaltCause ];
> +  };

I thought it would be best to make users consciously decide which program they want to run, rather than having `nix run` (or similar) dictate a "random" default
