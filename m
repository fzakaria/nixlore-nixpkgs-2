From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-touchpad-switch: init at 1.0.7
Date: Sun, 30 Apr 2023 17:25:44 +0000
Message-ID: <229145.rc1181266225@nixpkgs.nixlore.dev>
In-Reply-To: <229145.patch.9d079db91725@nixpkgs.nixlore.dev>
References: <229145@nixpkgs.nixlore.dev> <229145.patch.9d079db91725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229145#discussion_r1181266225
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/tuxedo-touchpad-switch/default.nix b/pkgs/misc/drivers/tuxedo-touchpad-switch/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchFromGitHub ({
> +    owner = "tuxedocomputers";
> +    repo = "tuxedo-touchpad-switch";
> +    rev = "v1.0.7";
> +    fetchSubmodules = false;
> +    sha256 = "sha256-6it84mQkTGko5uiqdWRmgwfpQnNLK+14J7YCC2Ni98k=";
> +  });

```suggestion
  };
```
