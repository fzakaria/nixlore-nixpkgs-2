From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ananicy: init at unstable-2021-11-05
Date: Wed, 10 Nov 2021 23:19:30 +0000
Message-ID: <144933.rc747060757@nixpkgs.nixlore.dev>
In-Reply-To: <144933.patch.3914c5dba6a1@nixpkgs.nixlore.dev>
References: <144933@nixpkgs.nixlore.dev> <144933.patch.3914c5dba6a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144933#discussion_r747060757
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ananicy-cpp/default.nix b/pkgs/misc/ananicy-cpp/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rev = "6a14fe7353221c89347eddbbcafb35cf5fee4758";
> +    sha256 = "sha256-V0QPXC17ZD2c4MK3DAkzoPgKOU5V5BjfQKUk7I6f8WM=";
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    cmake
> +    systemd

Why is this declared twice (once here and again on `buildInputs`) :thinking: ?
