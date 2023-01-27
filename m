From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ttach: init at 0.0.3
Date: Fri, 27 Jan 2023 00:20:33 +0000
Message-ID: <205245.rc1088469141@nixpkgs.nixlore.dev>
In-Reply-To: <205245.patch.c7bc08082ac6@nixpkgs.nixlore.dev>
References: <205245@nixpkgs.nixlore.dev> <205245.patch.c7bc08082ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205245#discussion_r1088469141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttach/default.nix b/pkgs/development/python-modules/ttach/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  meta = with lib; {
> +    description = "Image Test Time Augmentation with PyTorch";
> +    homepage = "https://github.com/qubvel/ttach";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ cfhammill ];
> +  };
> +
> +}

```suggestion
  };
}
```
