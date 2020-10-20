From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcetrail: 2019.3.46 -> 2020.2.43
Date: Tue, 20 Oct 2020 20:00:25 +0000
Message-ID: <95530.rc508802240@nixpkgs.nixlore.dev>
In-Reply-To: <95530.patch.f806d4c79ac2@nixpkgs.nixlore.dev>
References: <95530@nixpkgs.nixlore.dev> <95530.patch.f806d4c79ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95530#discussion_r508802240
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -1,77 +1,207 @@
> [...]
> +  doCheck = true;
> 
>    meta = with stdenv.lib; {
>      homepage = "https://www.sourcetrail.com";
>      description = "A cross-platform source explorer for C/C++ and Java";
> -    platforms = [ "x86_64-linux" ];
> -    license = licenses.unfree;
> -    maintainers = with maintainers; [ midchildan ];

Did you remove the maintainers list on purpose?
