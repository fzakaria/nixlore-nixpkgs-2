From: "cimm" <cimm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] scalingo: init at 1.29.1
Date: Wed, 25 Oct 2023 08:39:53 +0000
Message-ID: <224858.rc1371375265@nixpkgs.nixlore.dev>
In-Reply-To: <224858.rc1365037313@nixpkgs.nixlore.dev>
References: <224858@nixpkgs.nixlore.dev> <224858.rc1365037313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224858#discussion_r1371375265
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scalingo/default.nix b/pkgs/development/tools/scalingo/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "cli";
> +    rev = version;
> +    sha256 = "sha256-xBf+LIwlpauJd/0xJIQdfEa0rxph3BJPuMY4+0s+Bb4=";
> +  };
> +
> +  vendorHash = null;
> +
> +  ldflags = [

The ldflags make the resulting binary a little smaller: 13 instead of 14M. I guess they are not really needed so I removed the ldflags.
