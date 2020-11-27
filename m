From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GVST: init at 0.0.1-beta
Date: Fri, 27 Nov 2020 01:29:45 +0000
Message-ID: <96190.rc531307612@nixpkgs.nixlore.dev>
In-Reply-To: <96190.patch.5d98a93dbce6@nixpkgs.nixlore.dev>
References: <96190@nixpkgs.nixlore.dev> <96190.patch.5d98a93dbce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96190#discussion_r531307612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/GVST/default.nix b/pkgs/applications/audio/GVST/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  src = fetchurl {
> +    curlOpts = [ "-O" "-H" "Referer: https://www.gvst.co.uk/portpage.htm"];
> +    url = "https://www.gvst.co.uk/dl/AllGVSTLinux64Beta.zip";
> +    sha256 = "0nv64pyyjz3inxsd0grcp5sjckrx6p84zyl08jjrmzwyha4ic420";
> +  };
> +
> +  nativeBuildInputs = [ unzip autoPatchelfHook ];

```suggestion
  nativeBuildInputs = [ autoPatchelfHook ];
```
