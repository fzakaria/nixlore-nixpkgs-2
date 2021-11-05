From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: init at 0.7.1
Date: Fri, 05 Nov 2021 15:00:23 +0000
Message-ID: <144012.rc743737552@nixpkgs.nixlore.dev>
In-Reply-To: <144012.patch.0db450fc4f2b@nixpkgs.nixlore.dev>
References: <144012@nixpkgs.nixlore.dev> <144012.patch.0db450fc4f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144012#discussion_r743737552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ndn-tools/default.nix b/pkgs/tools/networking/ndn-tools/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    LD_LIBRARY_PATH=build/ build/unit-tests
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "http://named-data.net/";
> +    description = "Named Data Neworking (NDN) Essential Tools";
> +    license = licenses.gpl3Plus;
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = platforms.unix;
```
