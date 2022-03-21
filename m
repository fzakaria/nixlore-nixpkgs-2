From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pip-audit: init at 2.0.0
Date: Mon, 21 Mar 2022 08:21:23 +0000
Message-ID: <163588.rc830847779@nixpkgs.nixlore.dev>
In-Reply-To: <163588.rc825360220@nixpkgs.nixlore.dev>
References: <163588@nixpkgs.nixlore.dev> <163588.rc825360220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163588#discussion_r830847779
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pip-audit/default.nix b/pkgs/development/tools/pip-audit/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "trailofbits";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-JHRUYugptbsbqyXy5IxBVQq1NNbTR1xdt791ZQ2jP7s=";
> +  };
> +
> +  propagatedBuildInputs = with py.pkgs; [

Thanks
