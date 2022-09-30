From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jot: init at 0.1.1
Date: Fri, 30 Sep 2022 18:36:26 +0000
Message-ID: <193732.rc984856649@nixpkgs.nixlore.dev>
In-Reply-To: <193732.patch.57d7a7d809b8@nixpkgs.nixlore.dev>
References: <193732@nixpkgs.nixlore.dev> <193732.patch.57d7a7d809b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193732#discussion_r984856649
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jot/default.nix b/pkgs/applications/misc/jot/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  cargoSha256 = "sha256-8nRO01/hUKT6Jt7/3Sw2+aLU6hITSNl6nn9UEAvfyJY=";
> +
> +  meta = with lib; {
> +    description = "Rapid note management for the terminal";
> +    homepage = "https://github.com/araekiel/jot";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ dit7ya ];
> +  };

```suggestion
    mainProgram = "jt";
  };
```
