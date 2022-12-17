From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maui-shell: init at 0.5.6
Date: Sat, 17 Dec 2022 10:15:55 +0000
Message-ID: <205800.rc1051379921@nixpkgs.nixlore.dev>
In-Reply-To: <205800.patch.0d48f4092151@nixpkgs.nixlore.dev>
References: <205800@nixpkgs.nixlore.dev> <205800.patch.0d48f4092151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205800#discussion_r1051379921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/maui-core/default.nix b/pkgs/development/libraries/maui-core/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    description = "Core libraries to manage the desktop to be shared between Maui Settings and Cask";
> +    homepage = "https://github.com/Nitrux/maui-core";
> +    license = licenses.lgpl3;
> +    maintainers = with maintainers; [ onny ];
> +  };
> +
> +}

```suggestion
  };
}
```
