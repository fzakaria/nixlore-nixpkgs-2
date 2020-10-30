From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cshatag: init at 2019-12-03
Date: Fri, 30 Oct 2020 10:09:43 +0000
Message-ID: <102102.rc514990946@nixpkgs.nixlore.dev>
In-Reply-To: <102102.rc514981359@nixpkgs.nixlore.dev>
References: <102102@nixpkgs.nixlore.dev> <102102.rc514981359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102102#discussion_r514990946
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cshatag/default.nix b/pkgs/os-specific/linux/cshatag/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    make install $makeFlags
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool to detect silent data corruption";
> +    homepage = "https://github.com/rfjakob/cshatag";
> +    license = licenses.mit;
> +    platform = platforms.linux;

Thank you, I always seem to make this typo.
