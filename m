From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs: gstreamer plugin
Date: Thu, 10 Sep 2020 17:36:58 +0000
Message-ID: <94067.rc486518254@nixpkgs.nixlore.dev>
In-Reply-To: <94067.patch.da74d0773374@nixpkgs.nixlore.dev>
References: <94067@nixpkgs.nixlore.dev> <94067.patch.da74d0773374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94067#discussion_r486518254
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/obs-gstreamer.nix b/pkgs/applications/video/obs-studio/obs-gstreamer.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "obs-gstreamer";
> +  version = "v0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "fzwoch";
> +    repo = "obs-gstreamer";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
