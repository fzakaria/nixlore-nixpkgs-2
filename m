From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugdata: init at 0.8.0
Date: Sun, 17 Dec 2023 15:48:07 +0000
Message-ID: <253056.rc1429195659@nixpkgs.nixlore.dev>
In-Reply-To: <253056.rc1429173420@nixpkgs.nixlore.dev>
References: <253056@nixpkgs.nixlore.dev> <253056.rc1429173420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253056#discussion_r1429195659
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plugdata/default.nix b/pkgs/applications/audio/plugdata/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    ensureNewerSourcesForZipFilesHook
> +    graphicsmagick

I'm using it to generate resized icons. Might be able to switch it over, I'll see.
(edit: it was easy)
