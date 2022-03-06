From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tubular: init at 2022.2.1
Date: Sun, 06 Mar 2022 18:31:39 +0000
Message-ID: <161538.rc820270208@nixpkgs.nixlore.dev>
In-Reply-To: <161538.rc820155328@nixpkgs.nixlore.dev>
References: <161538@nixpkgs.nixlore.dev> <161538.rc820155328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161538#discussion_r820270208
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tubular/default.nix b/pkgs/tools/networking/tubular/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  # check fails
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "BSD socket API on steroids";
> +    homepage = "https://github.com/cloudflare/tubular";
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;

> it utilizes eBPF

eBPF is Linux-only, AFAIK, and the requirements state at least Linux v5.10.
