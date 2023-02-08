From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curv: init at 0.5
Date: Wed, 08 Feb 2023 02:35:36 +0000
Message-ID: <215119.rc1099582433@nixpkgs.nixlore.dev>
In-Reply-To: <215119.patch.96c0ecaed56b@nixpkgs.nixlore.dev>
References: <215119@nixpkgs.nixlore.dev> <215119.patch.96c0ecaed56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215119#discussion_r1099582433
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/curv/default.nix b/pkgs/applications/graphics/curv/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    repo = "curv";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-m4p5uxRk6kEJUilmbQ1zJcQDRvRCV7pkxnqupZJxyjo=";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [
> +    cmake

`cmake` should be in `nativeBuildInputs`
