From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: init at 2021-06-22-409efe02 (jpeg-xl reference implementation)
Date: Tue, 22 Jun 2021 16:38:34 +0000
Message-ID: <103160.rc656398208@nixpkgs.nixlore.dev>
In-Reply-To: <103160.rc519484564@nixpkgs.nixlore.dev>
References: <103160@nixpkgs.nixlore.dev> <103160.rc519484564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103160#discussion_r656398208
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jpeg-xl/default.nix b/pkgs/development/libraries/jpeg-xl/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    # Temporary workaround for https://gitlab.com/wg1/jpeg-xl/-/issues/57
> +    url = "https://gitlab.com/nh21/jpeg-xl";
> +    # url = "https://gitlab.com/wg1/jpeg-xl";
> +    rev = "8f2e08572e686b8016e1efac0a5eb5bc7fca1b81";
> +    sha256 = "0i58vr1jmawma4jck3v2ym76adksknj8jasnxvfj96zs2q5y025i";
> +    # There are various submodules in `third_party/`.
> +    fetchSubmodules = true;
> +    # The `CMakeLists.txt` errors on absence of `.git` directories.

This seems to be addressed in the current version of `jpeg-xl`, it no longer errors on absence of `.git` directories.
