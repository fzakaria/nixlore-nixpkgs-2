From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ugrep: init at 2.4.1
Date: Thu, 23 Jul 2020 02:41:49 +0000
Message-ID: <93296.rc459186940@nixpkgs.nixlore.dev>
In-Reply-To: <93296.rc458474382@nixpkgs.nixlore.dev>
References: <93296@nixpkgs.nixlore.dev> <93296.rc458474382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93296#discussion_r459186940
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ugrep/default.nix b/pkgs/tools/text/ugrep/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = {
> +    description = "Ultra fast grep with interactive query UI";
> +    homepage = "https://github.com/Genivia/ugrep";
> +    maintainers = with stdenv.lib.maintainers; [ numkem ];
> +    license = stdenv.lib.licenses.bsd3;
> +    platforms = stdenv.lib.platforms.all;
> +  };

I don't know, I was just following https://nix.dev/anti-patterns/index.html
