From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexttrace: init at 1.1.3
Date: Wed, 08 Mar 2023 02:07:15 +0000
Message-ID: <218771.rc1128872142@nixpkgs.nixlore.dev>
In-Reply-To: <218771.rc1128852383@nixpkgs.nixlore.dev>
References: <218771@nixpkgs.nixlore.dev> <218771.rc1128852383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218771#discussion_r1128872142
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nexttrace/default.nix b/pkgs/tools/networking/nexttrace/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  doCheck = false; # its tests require networking
> +
> +  meta = with lib; {
> +    description = "An open source visual route tracking CLI tool";
> +    homepage = "https://mtr.moe";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ sharzy ];
> +    platforms = platforms.unix;

I see you built it on darwin too, my bad.
