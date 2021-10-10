From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init themechanger
Date: Sun, 10 Oct 2021 18:43:30 +0000
Message-ID: <141123.rc725680795@nixpkgs.nixlore.dev>
In-Reply-To: <141123.patch.5164efef5eaf@nixpkgs.nixlore.dev>
References: <141123@nixpkgs.nixlore.dev> <141123.patch.5164efef5eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141123#discussion_r725680795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/themechanger/default.nix b/pkgs/applications/misc/themechanger/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  format = "other";
> +  src = fetchFromGitHub {
> +    owner = "ALEX11BR";
> +    repo = "ThemeChanger";
> +    rev = "v${version}";
> +    sha256 = "1v08fypbkwsgb78xam3ij5vrlrf67nb58mv7c7d9d9f7lflb3kwl";
> +  };
> +  nativeBuildInputs = [

```suggestion
  };

  nativeBuildInputs = [
```
