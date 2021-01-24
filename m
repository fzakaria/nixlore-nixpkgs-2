From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.6.0 -> 3.8.0
Date: Sun, 24 Jan 2021 07:57:49 +0000
Message-ID: <110652.rc563254032@nixpkgs.nixlore.dev>
In-Reply-To: <110652.patch.c841fa4908cb@nixpkgs.nixlore.dev>
References: <110652@nixpkgs.nixlore.dev> <110652.patch.c841fa4908cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110652#discussion_r563254032
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -220,6 +230,6 @@ in stdenv.mkDerivation rec {
>      homepage = "https://github.com/cdr/code-server";
>      license = licenses.mit;
>      maintainers = with maintainers; [ offline ];
> -    platforms = ["x86_64-linux"];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" ];

aarch64 is missing in platforms
