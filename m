From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuhi: init at 0.5
Date: Mon, 03 Jan 2022 16:28:35 +0000
Message-ID: <153353.rc777578516@nixpkgs.nixlore.dev>
In-Reply-To: <153353.patch.d551a1ce219f@nixpkgs.nixlore.dev>
References: <153353@nixpkgs.nixlore.dev> <153353.patch.d551a1ce219f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153353#discussion_r777578516
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuhi/default.nix b/pkgs/applications/misc/tuhi/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    repo = name;
> +    rev = "${version}";
> +    sha256 = "17kggm9c423vj7irxx248fjc8sxvkp9w1mgawlx1snrii817p3db";
> +  };
> +
> +  meta = with lib; {
> +    description = "DBus daemon to access Wacom SmartPad devices";
> +    homepage = https://github.com/tuhiproject/tuhi;

```suggestion
    homepage = "https://github.com/tuhiproject/tuhi";
```
