From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.14.1 -> 2.0.1
Date: Sun, 10 Jan 2021 13:23:31 +0000
Message-ID: <108272.rc554567085@nixpkgs.nixlore.dev>
In-Reply-To: <108272.rc554566139@nixpkgs.nixlore.dev>
References: <108272@nixpkgs.nixlore.dev> <108272.rc554566139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108272#discussion_r554567085
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adblock/default.nix b/pkgs/development/python-modules/adblock/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +
> +  passthru.meta = with lib; {
> +    description = "Python wrapper for Brave's adblocking library, which is written in Rust";
> +    homepage = "https://github.com/ArniDagur/python-adblock/";
> +    maintainers = with maintainers; [ petabyteboy ];
> +    license = with licenses; [ asl20 mit ];
> +    platforms = with platforms; [ all ];

The change you commented on is already merged, see https://github.com/NixOS/nixpkgs/pull/108271
