From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bitwig-studio3: 3.1.3 -> 3.2.2
Date: Sun, 21 Jun 2020 08:40:32 +0000
Message-ID: <90461.rc443196627@nixpkgs.nixlore.dev>
In-Reply-To: <90461.rc443196526@nixpkgs.nixlore.dev>
References: <90461@nixpkgs.nixlore.dev> <90461.rc443196526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90461#discussion_r443196627
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
> @@ -2,11 +2,11 @@
> [...]
>    name = "bitwig-studio-${version}";
> -  version = "3.1.3";
> +  version = "3.2.1";
>  
>    src = fetchurl {
>      url = "https://downloads.bitwig.com/stable/${version}/bitwig-studio-${version}.deb";
> -    sha256 = "11z5flmp55ywgxyccj3pzhijhaggi42i2pvacg88kcpj0cin57vl";
> +    sha256 = "0lcqm4hbkz2d0dmh4ljix0r9cpqpqnjldm3r7f6dg54pcyr9s9c2";

3.2.2 is out already, so this PR might be updated accordingly, here is the right hash (which might save some time)
