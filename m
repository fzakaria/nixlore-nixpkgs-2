From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i-pi: init at 2.4.0
Date: Thu, 03 Jun 2021 11:38:38 +0000
Message-ID: <125238.rc644719145@nixpkgs.nixlore.dev>
In-Reply-To: <125238.rc643383596@nixpkgs.nixlore.dev>
References: <125238@nixpkgs.nixlore.dev> <125238.rc643383596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125238#discussion_r644719145
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i-pi/default.nix b/pkgs/development/python-modules/i-pi/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    wrapProgram $out/bin/i-pi \
> +      --set IPI_ROOT $out
> +  '';
> +
> +  meta = with lib; {
> +    description = "A universal force engine";
> +    license = licenses.gpl3Only;
> +    homepage = "http://ipi-code.org/";

I can confirm the problem. I suggest we leave it at `http`.
