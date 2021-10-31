From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: init at 0.7.1
Date: Sun, 31 Oct 2021 17:42:52 +0000
Message-ID: <144012.rc739854340@nixpkgs.nixlore.dev>
In-Reply-To: <144012.patch.0db450fc4f2b@nixpkgs.nixlore.dev>
References: <144012@nixpkgs.nixlore.dev> <144012.patch.0db450fc4f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144012#discussion_r739854340
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ndn-tools/default.nix b/pkgs/tools/networking/ndn-tools/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  # outputs = [ "dev" "out" ];
> +
> +  meta = with lib; {
> +    homepage = "http://named-data.net/";
> +    description = "Named Data Neworking (NDN) Essential Tools";
> +    license = licenses.lgpl3;

According to the [file header](https://github.com/named-data/ndn-tools/blob/master/core/version.cpp.in) the license is `GPLv3+`.

```suggestion
    license = licenses.gpl3Plus;
```
