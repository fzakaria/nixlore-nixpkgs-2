From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcat: init at unstable-2021-09-06
Date: Sat, 02 Oct 2021 22:45:29 +0000
Message-ID: <140202.rc720738043@nixpkgs.nixlore.dev>
In-Reply-To: <140202.patch.27c050932348@nixpkgs.nixlore.dev>
References: <140202@nixpkgs.nixlore.dev> <140202.patch.27c050932348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140202#discussion_r720738043
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/webcat/default.nix b/pkgs/tools/misc/webcat/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  vendorSha256 = "1apnra58mqrazbq53f0qlqnyyhjdvvdz995yridxva0fxmwpwcjy";
> +
> +  meta = with lib; {
> +    homepage = "https://rumpelsepp.org/blog/ssh-through-websocket/";
> +    description = "The lightweight swiss army knife for websockets";
> +    license = licenses.gpl3Plus;

are you sure this is gpl3Plus? I can't find any mentions of "any later version"
