From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencomposite: init at unstable-2023-07-02
Date: Mon, 11 Sep 2023 08:28:50 +0000
Message-ID: <245858.rc1321179629@nixpkgs.nixlore.dev>
In-Reply-To: <245858.rc1321167196@nixpkgs.nixlore.dev>
References: <245858@nixpkgs.nixlore.dev> <245858.rc1321167196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245858#discussion_r1321179629
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/opencomposite/default.nix b/pkgs/applications/graphics/opencomposite/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    owner = "znixian";
> +    repo = "OpenOVR";
> +    rev = "a59b16204a1ee61a59413667a516375071a113f0";
> +    hash = "sha256-JSVd/+A/WldP+A2vOOG4lbwb4QCE/PymEm4VbjUxWrw=";
> +  };
> +
> +  patches = [
> +    ./cmake-use-find_package-where-needed.patch

I sadly don't have an upstream patch for this. I could try to improve the detection of system libraries in the upstream project before we merge this.

I am going to add a comment about the patch for now.
