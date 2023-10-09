From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audio-sharing: init at 0.2.2
Date: Mon, 09 Oct 2023 13:04:13 +0000
Message-ID: <259976.rc1350282070@nixpkgs.nixlore.dev>
In-Reply-To: <259976@nixpkgs.nixlore.dev>
References: <259976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259976#discussion_r1350282070
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audio-sharing/default.nix b/pkgs/applications/audio/audio-sharing/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pname = "audio-sharing";
> +  version = "0.2.2";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "World";
> +    repo = "AudioSharing";
> +    rev = "v${finalAttrs.version}";

```suggestion
    rev = finalAttrs.version;
```
