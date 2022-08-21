From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Sun, 21 Aug 2022 18:11:40 +0000
Message-ID: <187730.rc950881804@nixpkgs.nixlore.dev>
In-Reply-To: <187730.patch.6b45d2a1d2c6@nixpkgs.nixlore.dev>
References: <187730@nixpkgs.nixlore.dev> <187730.patch.6b45d2a1d2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187730#discussion_r950881804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "video-trimmer";
> +  version = "0.7.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "YaLTeR";
> +    repo = "video-trimmer";
> +    domain = "gitlab.gnome.org";

```suggestion
    domain = "gitlab.gnome.org";
    owner = "YaLTeR";
    repo = "video-trimmer";
```
