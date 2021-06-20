From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tts: 0.0.14 -> 0.0.15
Date: Sun, 20 Jun 2021 20:01:54 +0000
Message-ID: <125695.rc654982094@nixpkgs.nixlore.dev>
In-Reply-To: <125695.patch.841dd58a1592@nixpkgs.nixlore.dev>
References: <125695@nixpkgs.nixlore.dev> <125695.patch.841dd58a1592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125695#discussion_r654982094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anyascii/default.nix b/pkgs/development/python-modules/anyascii/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1b6jdd9nx15py0jqjdn154m6m491517sqlk57bbyj3x4xzywadkh";
> +  };
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +

Missing pythonImportsCheck.
