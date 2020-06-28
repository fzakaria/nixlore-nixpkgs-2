From: "bmilanov" <bmilanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxpmicro-mfgtools: init at 1.3.191
Date: Sun, 28 Jun 2020 14:05:00 +0000
Message-ID: <91634.rc446655257@nixpkgs.nixlore.dev>
In-Reply-To: <91634.rc446551549@nixpkgs.nixlore.dev>
References: <91634@nixpkgs.nixlore.dev> <91634.rc446551549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91634#discussion_r446655257
X-GitHub-Login: bmilanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix b/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    description = "uuu (Universal Update Utility), mfgtools 3.0";
> +    longDescription = ''
> +      Freescale/NXP I.MX Chip image deploy tools.
> +    '';
> +    homepage = https://github.com/NXPmicro/mfgtools;
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.bmilanov ];
> +    platforms = [ "x86_64-linux" ];

It says it's cross-platform, but I wanted to add only the platform that I am working on.

Should I add all stated working, or should I add only confirmed platforms?

A bit more info, at:

    https://github.com/NXPmicro/mfgtools/releases

NXP publishes compiled binaries, and I can confirm that the one for Windows works.
