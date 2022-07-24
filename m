From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tere: init at 1.1.0
Date: Sun, 24 Jul 2022 05:33:53 +0000
Message-ID: <182654.rc928198621@nixpkgs.nixlore.dev>
In-Reply-To: <182654.rc928191771@nixpkgs.nixlore.dev>
References: <182654@nixpkgs.nixlore.dev> <182654.rc928191771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182654#discussion_r928198621
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tere/default.nix b/pkgs/tools/misc/tere/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    cargoPatches = [ ./brokentest.patch ];
> +
> +    meta = with lib; {
> +      description = "A faster alternative to cd + ls";
> +      homepage = "https://github.com/mgunyho/tere";
> +      license = licenses.eupl12;
> +      maintainers = [ maintainers.ProducerMatt ];
> +      platforms = platforms.all;

I like your suggestions. Should I rebase them into the original commit or add them as a separate commit?
