From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dosbox-staging: 0.78.1 -> 0.80.1
Date: Sat, 11 Feb 2023 01:48:35 +0000
Message-ID: <215686.rc1103474665@nixpkgs.nixlore.dev>
In-Reply-To: <215686.rc1103471993@nixpkgs.nixlore.dev>
References: <215686@nixpkgs.nixlore.dev> <215686.rc1103471993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215686#discussion_r1103474665
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/irr1/default.nix b/pkgs/development/libraries/irr1/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {
> +    description = "A DSP IIR realtime filter library written in C++";
> +    downloadPage = "https://github.com/berndporr/iir1";
> +    homepage = "http://berndporr.github.io/iir1/";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.AndersonTorres ];

In theory, all platforms: https://github.com/berndporr/iir1#compilation-from-source
But I haven't tested other platforms than `linux-x86_64` locally. CI seems happy.
