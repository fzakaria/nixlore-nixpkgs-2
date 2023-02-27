From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.16.0 -> 0.18.4
Date: Mon, 27 Feb 2023 23:30:27 +0000
Message-ID: <214799.rc1119421084@nixpkgs.nixlore.dev>
In-Reply-To: <214799.patch.34b27d45c174@nixpkgs.nixlore.dev>
References: <214799@nixpkgs.nixlore.dev> <214799.patch.34b27d45c174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214799#discussion_r1119421084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/libcbs.nix b/pkgs/servers/sunshine/libcbs.nix
> @@ -0,0 +1,61 @@
> [...]
> +    owner = "LizardByte";
> +    repo = "build-deps";
> +
> +    # repo is not versioned -- used latest commit combined with Sunshine release
> +    rev = "d6e889188ca10118d769ee1ee3cddf9cf485642b";
> +
> +    sha256 = "sha256-6xQDJey5JrZXyZxS/yhUBvFi6UD5MsQ3uVtUFrG09Vc=";
> +    fetchSubmodules = true;

```suggestion
  version = "unstable-2022-02-07";

  src = fetchFromGitHub {
    owner = "LizardByte";
    repo = "build-deps";
    # repo is not versioned -- used latest commit combined with Sunshine release
    rev = "d6e889188ca10118d769ee1ee3cddf9cf485642b";
    fetchSubmodules = true;
    sha256 = "sha256-6xQDJey5JrZXyZxS/yhUBvFi6UD5MsQ3uVtUFrG09Vc=";
```
