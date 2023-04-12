From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anylogic-ple: init at 8.8.6
Date: Wed, 12 Apr 2023 15:20:20 +0000
Message-ID: <224169.rc1164291328@nixpkgs.nixlore.dev>
In-Reply-To: <224169.rc1163836518@nixpkgs.nixlore.dev>
References: <224169@nixpkgs.nixlore.dev> <224169.rc1163836518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224169#discussion_r1164291328
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/anylogic/default.nix b/pkgs/applications/science/logic/anylogic/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +    meta = with lib; {
> +      homepage = "https://www.anylogic.com/";
> +      description = "AnyLogic is a cross-platform multimethod simulation modeling tool developed by The AnyLogic Company (former XJ Technologies). It supports agent-based, discrete event, and system dynamics simulation methodologies";
> +      sourceProvenance = with sourceTypes; [binaryBytecode];
> +      license = licenses.unfreeRedistributable;
> +      platforms = ["x86_64-linux" "x86_64-darwin"];
> +      maintainers = with maintainers; [zahrun];

I was trusting Alejandra with formatting, but I see that the WIP rfc recommends more spacing https://github.com/NixOS/rfcs/pull/101. I will take that into account.
