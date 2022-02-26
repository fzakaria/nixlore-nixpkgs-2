From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: 4.9.4 -> 4.9.5
Date: Sat, 26 Feb 2022 13:22:44 +0000
Message-ID: <161962.rc815310554@nixpkgs.nixlore.dev>
In-Reply-To: <161962.patch.3508d612dac8@nixpkgs.nixlore.dev>
References: <161962@nixpkgs.nixlore.dev> <161962.patch.3508d612dac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161962#discussion_r815310554
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/filebot/default.nix b/pkgs/applications/video/filebot/default.nix
> @@ -10,11 +10,11 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "filebot";
> -  version = "4.9.4";
> +  version = "4.9.5";
>  
>    src = fetchurl {
>      url = "https://web.archive.org/web/20210326102451/https://get.filebot.net/filebot/FileBot_${version}/FileBot_${version}-portable.tar.xz";

```suggestion
    url = "https://web.archive.org/web/20220226124706/https://get.filebot.net/filebot/FileBot_${version}/FileBot_${version}-portable.tar.xz";
```

While the old timestamp also seems to work this is the correct timestamp for the web archive snaphsot.
