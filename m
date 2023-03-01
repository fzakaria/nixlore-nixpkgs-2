From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittyup: init at 1.2.2
Date: Wed, 01 Mar 2023 12:24:56 +0000
Message-ID: <218846.rc1121638349@nixpkgs.nixlore.dev>
In-Reply-To: <218846.rc1121077900@nixpkgs.nixlore.dev>
References: <218846@nixpkgs.nixlore.dev> <218846.rc1121077900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218846#discussion_r1121638349
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  };
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=OFF"
> +    "-DUSE_SYSTEM_CMARK=ON"
> +    "-DUSE_SYSTEM_GIT=ON"
> +    "-DUSE_SYSTEM_HUNSPELL=ON"
> +    # "-DUSE_SYSTEM_LIBGIT2=ON" # upstream uses its own fork of libgit2

It still looks like "I forgot the cleanup before upload".
Any person a bit more curious that looks at this will be tented to uncomment the line to discover that, ehr, _in a future release this may be possible, but that right now it doesn't work_.

Elaborate a better comment explaining why you are commenting an otherwise executable line.
