From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasher: 2018-04-03 -> unstable-2021-04-25
Date: Mon, 10 May 2021 16:49:20 +0000
Message-ID: <122470.rc629516655@nixpkgs.nixlore.dev>
In-Reply-To: <122470.patch.675c4123bb08@nixpkgs.nixlore.dev>
References: <122470@nixpkgs.nixlore.dev> <122470.patch.675c4123bb08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122470#discussion_r629516655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/dasher/default.nix b/pkgs/applications/accessibility/dasher/default.nix
> @@ -1,22 +1,35 @@
> [...]
> -    owner = "dasher-project";
> -    repo = "dasher";
> -    rev = "9ab12462e51d17a38c0ddc7f7ffe1cb5fe83b627";
> -    sha256 = "1r9xn966nx3pv2bidd6i3pxmprvlw6insnsb38zabmac609h9d9s";
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = pname;

```suggestion
    repo = "dasher";;
```
