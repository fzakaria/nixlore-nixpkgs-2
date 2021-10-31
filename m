From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemdgenie: init at 0.99.0
Date: Sun, 31 Oct 2021 13:18:05 +0000
Message-ID: <143984.rc739810041@nixpkgs.nixlore.dev>
In-Reply-To: <143984.patch.5879cfa6a7cd@nixpkgs.nixlore.dev>
References: <143984@nixpkgs.nixlore.dev> <143984.patch.5879cfa6a7cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143984#discussion_r739810041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/systemdgenie/default.nix b/pkgs/applications/system/systemdgenie/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, fetchFromGitLab
> +, kdelibs4support
> +, wrapQtAppsHook
> +}:
> +stdenv.mkDerivation rec{
> +  pname = "SystemdGenie";
> +  version = "0.99.0";
> +  src = fetchFromGitLab {

```suggestion
}:

stdenv.mkDerivation rec{
  pname = "systemdgenie";
  version = "0.99.0";

  src = fetchFromGitLab {
```

pname should match attr.
