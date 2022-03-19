From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipecontrol: init at 0.2.2
Date: Sat, 19 Mar 2022 19:49:14 +0000
Message-ID: <164808.rc830520670@nixpkgs.nixlore.dev>
In-Reply-To: <164808.patch.01d5f5c324c8@nixpkgs.nixlore.dev>
References: <164808@nixpkgs.nixlore.dev> <164808.patch.01d5f5c324c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164808#discussion_r830520670
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pipecontrol/default.nix b/pkgs/applications/audio/pipecontrol/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    qttools
> +    qtquickcontrols2
> +  ];
> +
> +  meta = with lib; {
> +    description = "Pipewire control GUI program in Qt (Kirigami2)";
> +    homepage = "https://github.com/portaloffreedom/pipecontrol";
> +    license = licenses.gpl3;

According to the [file header](https://github.com/portaloffreedom/pipecontrol/blob/master/src/systemdservice.cpp#L5-L7) is the license `GPLv3`.

```suggestion
    license = licenses.gpl3Only;
```
