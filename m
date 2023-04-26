From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbook: init at 1.4.6
Date: Wed, 26 Apr 2023 22:10:11 +0000
Message-ID: <228401.rc1178445211@nixpkgs.nixlore.dev>
In-Reply-To: <228401.patch.8928ef4aefc5@nixpkgs.nixlore.dev>
References: <228401@nixpkgs.nixlore.dev> <228401.patch.8928ef4aefc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228401#discussion_r1178445211
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/termbook/default.nix b/pkgs/tools/text/termbook/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "Bo3DI0cMXIfP7ZVr8MAW/Tmv+4mEJBIQyLvRfVBDG8c=";
> +  };
> +
> +  cargoSha256 = "sha256-9fFvJJlDzBmbI7hes/wfjAk1Cl2H55T5n8HLnUmDw/c=";
> +
> +  meta = with lib; {
> +    description = "A runner for `mdbooks` to keep your documentation tested.";

```suggestion
    description = "A runner for `mdbooks` to keep your documentation tested";
```
