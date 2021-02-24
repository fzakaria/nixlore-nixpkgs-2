From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/add ring doorbell
Date: Wed, 24 Feb 2021 00:05:16 +0000
Message-ID: <114181.rc581481502@nixpkgs.nixlore.dev>
In-Reply-To: <114181@nixpkgs.nixlore.dev>
References: <114181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114181#discussion_r581481502
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ring_doorbell/default.nix b/pkgs/development/python-modules/ring_doorbell/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "ring_doorbell" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tchellomello/python-ring-doorbell";
> +    description = "A Python library to communicate with Ring Door Bell (https://ring.com/)";
> +    license = licenses.lgpl2;

The license tag in the `setup.py` file says [LGPLv2+](https://github.com/tchellomello/python-ring-doorbell/blob/master/setup.py#L23).

```suggestion
    license = licenses.lgpl2Plus;
```
