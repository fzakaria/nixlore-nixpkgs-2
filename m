From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] touchegg: 1.1.1 -> 2.0.8
Date: Mon, 12 Apr 2021 00:54:05 +0000
Message-ID: <116393.rc611273127@nixpkgs.nixlore.dev>
In-Reply-To: <116393.patch.fc1f539222bb@nixpkgs.nixlore.dev>
References: <116393@nixpkgs.nixlore.dev> <116393.patch.fc1f539222bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116393#discussion_r611273127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/touchegg/default.nix b/pkgs/tools/inputmethods/touchegg/default.nix
> @@ -1,26 +1,40 @@
> [...]
> -    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/touchegg/${pname}-${version}.tar.gz";
> -    sha256 = "95734815c7219d9a71282f3144b3526f2542b4fa270a8e69d644722d024b4038";
> +  version = "2.0.8";
> +  src = fetchFromGitHub {
> +    owner = "JoseExposito";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1v1sskyxmvbc6j4l31zbabiklfmy2pm77bn0z0baj1dl3wy7xcj2";

```suggestion
    sha256 = "1adnqlb88yljwjybz0gsb948f7svyv01k2v5x2hhwgr0k85q8ic9";
```
