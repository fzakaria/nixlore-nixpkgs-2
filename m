From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive_latest: init at 2023.20230606
Date: Sun, 11 Jun 2023 19:51:11 +0000
Message-ID: <236382.rc1225912614@nixpkgs.nixlore.dev>
In-Reply-To: <236382@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382#discussion_r1225912614
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/latest.nix b/pkgs/tools/typesetting/tex/texlive/latest.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # receiving updates, so we can't use those directly. Stable snapshots
> +  # need to be used instead. Ideally, for the release branches of NixOS we
> +  # should be switching to the tlnet-final versions
> +  # (https://tug.org/historic/).
> +  urlPrefixes = with version;
> +    [
> +      # CTAN mirror, not frozen, might result in misses
> +      "https://ftp.rrze.uni-erlangen.de/ctan/systems/texlive/tlnet"

(We can do this now, because copy-tarballs will try every url until one works.)
