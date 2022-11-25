From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: 1.0.32 -> 1.1.1
Date: Fri, 25 Nov 2022 20:37:00 +0000
Message-ID: <202874.rc1032679417@nixpkgs.nixlore.dev>
In-Reply-To: <202874.rc1032666822@nixpkgs.nixlore.dev>
References: <202874@nixpkgs.nixlore.dev> <202874.rc1032666822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202874#discussion_r1032679417
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
> @@ -16,17 +16,19 @@
> [...]
>      # https://gitlab.com/sane-project/backends/-/issues/440
>      # unfortunately this make the url unpredictable on update, to find the link
>      # go to https://gitlab.com/sane-project/backends/-/releases and choose
> -    # the link with other in the URL.
> -    url = "https://gitlab.com/sane-project/backends/uploads/104f09c07d35519cc8e72e604f11643f/sane-backends-1.0.32.tar.gz";
> -    sha256 = "055iicihxa6b28iv5fnz13n67frdr5nrydq2c846f9x7q0vw4a1s";
> +    # the link under the heading "Other".
> +    src = fetchurl {

ahah I had fixed it locally but forgot to force push... thanks!
