From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-review: 2.0.0 -> 2.1.0
Date: Sat, 24 Apr 2021 16:23:29 +0000
Message-ID: <120485.rc619679071@nixpkgs.nixlore.dev>
In-Reply-To: <120485.rc619629802@nixpkgs.nixlore.dev>
References: <120485@nixpkgs.nixlore.dev> <120485.rc619629802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120485#discussion_r619679071
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-review/default.nix b/pkgs/applications/version-management/git-review/default.nix
> @@ -1,26 +1,38 @@
> [...]
> -    sha256 = "0dkyd5g2xmvsa114is3cd9qmki3hi6c06wjnra0f4xq3aqm0ajnj";
> +    hash = "sha256-3A1T+/iXhNeMS2Aww5jISoiNExdv9N9/kwyATSuwVTE=";
>    };
>  
> -  propagatedBuildInputs = [ pbr requests setuptools ];
> +  propagatedBuildInputs = [
> +    pbr
> +    requests

Thanks! Yep, it's only needed during build-time.
