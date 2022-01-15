From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: outsource component tests
Date: Sat, 15 Jan 2022 21:26:35 +0000
Message-ID: <155060.rc785353605@nixpkgs.nixlore.dev>
In-Reply-To: <155060.patch.6054fb82d5e5@nixpkgs.nixlore.dev>
References: <155060@nixpkgs.nixlore.dev> <155060.patch.6054fb82d5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155060#discussion_r785353605
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rpi-bad-power/default.nix b/pkgs/development/python-modules/rpi-bad-power/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python library to detect bad power supply on Raspberry Pi";
> +    homepage = "https://github.com/shenxn/rpi-bad-power";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ hexa ];

```suggestion
    maintainers = with maintainers; [ hexa ];
    platforms = platforms.linux;
```
