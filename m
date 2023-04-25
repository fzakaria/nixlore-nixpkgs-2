From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ytdlp-gui: init at 0.2.5
Date: Tue, 25 Apr 2023 18:35:35 +0000
Message-ID: <224140.rc1176890823@nixpkgs.nixlore.dev>
In-Reply-To: <224140.patch.c972ea25686f@nixpkgs.nixlore.dev>
References: <224140@nixpkgs.nixlore.dev> <224140.patch.c972ea25686f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224140#discussion_r1176890823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ytdlp-gui/default.nix b/pkgs/applications/misc/ytdlp-gui/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "ytdlp-gui";
> +    rev = "v${version}";
> +    sha256 = "sha256-BB2zM0EIPYkv5tMX6TCXVkLoz7HQCXVMOiEEwPJRAB0=";
> +  };
> +
> +  cargoSha256 = "sha256-1jvCcHDfMbVxsNI1iBngx8uEUkENeM7sbzSL0DgpK+o=";
> +
> +  nativeBuildInputs = with pkgs; [

```suggestion
  nativeBuildInputs = [
```
