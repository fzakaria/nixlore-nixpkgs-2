From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helvum: init at 0.2.0
Date: Mon, 24 May 2021 17:05:37 +0000
Message-ID: <124274.rc638127603@nixpkgs.nixlore.dev>
In-Reply-To: <124274.patch.61210e673eaf@nixpkgs.nixlore.dev>
References: <124274@nixpkgs.nixlore.dev> <124274.patch.61210e673eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124274#discussion_r638127603
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/helvum/default.nix b/pkgs/applications/audio/helvum/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "helvum";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "ryuukyu";
> +    repo = "helvum";

```suggestion
    repo = pname;
```
