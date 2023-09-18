From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colorized-logs: init at 2.6
Date: Mon, 18 Sep 2023 22:15:09 +0000
Message-ID: <255975.rc1329333449@nixpkgs.nixlore.dev>
In-Reply-To: <255975.rc1329331063@nixpkgs.nixlore.dev>
References: <255975@nixpkgs.nixlore.dev> <255975.rc1329331063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255975#discussion_r1329333449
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

> Add platforms

Okay.

> and mainProgram

This package has 4-5 different binaries depending on whether you count symlinks, I'm not sure that's sensible here.
