From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] netsurf: refactor
Date: Mon, 31 Jul 2023 05:52:16 +0000
Message-ID: <244876.rc1278818580@nixpkgs.nixlore.dev>
In-Reply-To: <244876.patch.1e4b26c83a57@nixpkgs.nixlore.dev>
References: <244876@nixpkgs.nixlore.dev> <244876.patch.1e4b26c83a57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244876#discussion_r1278818580
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/netsurf/buildsystem.nix b/pkgs/applications/networking/browsers/netsurf/buildsystem.nix
> @@ -1,24 +1,26 @@
> [...]
> +  meta = {
>      homepage = "https://www.netsurf-browser.org/";
>      description = "NetSurf browser shared build system";
> -    license = licenses.mit;
> -    maintainers = [ maintainers.vrthra maintainers.AndersonTorres ];
> -    platforms = platforms.unix;
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ samueldr vrthra AndersonTorres ];

```suggestion
    maintainers = with lib.maintainers; [ vrthra AndersonTorres ];
```

Sorry, I haven't been doing a job (good or bad) maintaining this.

And thank you for doing a refresh!
