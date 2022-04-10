From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add espeakup and pyttsx3 packages
Date: Sun, 10 Apr 2022 08:14:48 +0000
Message-ID: <168089.rc846736185@nixpkgs.nixlore.dev>
In-Reply-To: <168089.rc846728329@nixpkgs.nixlore.dev>
References: <168089@nixpkgs.nixlore.dev> <168089.rc846728329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168089#discussion_r846736185
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyttsx3/default.nix b/pkgs/development/python-modules/pyttsx3/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    sha256 = "a585b6d8cffc19bd92db1e0ccbd8aa9c6528dd2baa5a47045d6fed542a44aa19";
> +    format = "wheel";
> +    dist = "py3";
> +    python = "py3";
> +  };
> +
> +  doCheck = false;

Actually, looks like the comment about `doCheck = false` is still missing.
