From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gauge: 1.1.6 -> 1.4.3
Date: Fri, 11 Feb 2022 10:37:46 +0000
Message-ID: <157532.rc804531578@nixpkgs.nixlore.dev>
In-Reply-To: <157532.rc803907068@nixpkgs.nixlore.dev>
References: <157532@nixpkgs.nixlore.dev> <157532.rc803907068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157532#discussion_r804531578
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gauge/default.nix b/pkgs/development/tools/gauge/default.nix
> @@ -1,24 +1,25 @@
> [...]
> -   description = "Light weight cross-platform test automation";
> -   homepage    = "https://gauge.org";
> -   license     = licenses.gpl3;
> -   maintainers = [ maintainers.vdemeester ];
> -   platforms   = platforms.unix;
> +    description = "Light weight cross-platform test automation";
> +    homepage = "https://gauge.org";
> +    license = licenses.gpl3;

It changed in:
https://github.com/getgauge/gauge/commit/35a13be9335c919f6eefdcb15ba6688846044de2
