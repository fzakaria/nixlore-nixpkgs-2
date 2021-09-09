From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plyer: init at 2.0.0
Date: Thu, 09 Sep 2021 11:32:49 +0000
Message-ID: <136902.rc705241960@nixpkgs.nixlore.dev>
In-Reply-To: <136902.rc705079692@nixpkgs.nixlore.dev>
References: <136902@nixpkgs.nixlore.dev> <136902.rc705079692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136902#discussion_r705241960
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyer/default.nix b/pkgs/development/python-modules/plyer/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  meta = with lib; {
> +    description =
> +      "Plyer is a platform-independent api to use features commonly found on various platforms";
> +    homepage = "https://github.com/kivy/plyer";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rski ];
> +    broken = stdenv.isDarwin;

the plyer package is supposed to provide cross platform APIs that include darwin. I don't have access to macos hardware to fix it though. If anyone wants to pick it up they can though.
