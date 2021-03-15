From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] touchegg: 1.1.1 -> 2.0.8
Date: Mon, 15 Mar 2021 12:45:20 +0000
Message-ID: <116393.rc594302794@nixpkgs.nixlore.dev>
In-Reply-To: <116393.patch.fc1f539222bb@nixpkgs.nixlore.dev>
References: <116393@nixpkgs.nixlore.dev> <116393.patch.fc1f539222bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116393#discussion_r594302794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/touchegg/default.nix b/pkgs/tools/inputmethods/touchegg/default.nix
> @@ -1,26 +1,40 @@
> [...]
> -  version = "1.1.1";
> -  src = fetchurl {
> -    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/touchegg/${pname}-${version}.tar.gz";
> -    sha256 = "95734815c7219d9a71282f3144b3526f2542b4fa270a8e69d644722d024b4038";
> +  name = "touchegg";
> +  pname = "${name}";
> +  version = "2.0.8";
> +  src = fetchFromGitHub {

```suggestion
  pname = "touchegg";
  version = "2.0.8";

  src = fetchFromGitHub {
```
