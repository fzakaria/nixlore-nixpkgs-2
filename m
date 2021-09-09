From: "remgodow" <remgodow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Thu, 09 Sep 2021 11:45:29 +0000
Message-ID: <136998.rc705250304@nixpkgs.nixlore.dev>
In-Reply-To: <136998.rc703933961@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.rc703933961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r705250304
X-GitHub-Login: remgodow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jdownloader2/default.nix b/pkgs/applications/networking/jdownloader2/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  # Some easy metadata, in case I forget.
> +  meta = {
> +    homepage = "http://jdownloader.org/";
> +    description = "Free, open-source download management tool";
> +    license = lib.licenses.gpl3;
> +    platforms = lib.platforms.unix;
> +    maintainers = [ lib.maintainers.remgodow ];
> +  };

gpl3Plus
