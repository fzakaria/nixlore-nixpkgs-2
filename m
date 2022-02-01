From: "tomprince" <tomprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: Merge with / replace ec2-utils
Date: Tue, 01 Feb 2022 22:20:37 +0000
Message-ID: <110930.rc797087734@nixpkgs.nixlore.dev>
In-Reply-To: <110930.rc713168602@nixpkgs.nixlore.dev>
References: <110930@nixpkgs.nixlore.dev> <110930.rc713168602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110930#discussion_r797087734
X-GitHub-Login: tomprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/amazon-ec2-utils/default.nix b/pkgs/tools/virtualization/amazon-ec2-utils/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    owner = "aws";
> +    repo = "amazon-ec2-utils";
> +    rev = version;
> +    hash = "sha256:04dpxaaca144a74r6d93q4lp0d5l32v07rldj7v2v1c6s9nsf4mv";
> +  };
> +
> +  buildInputs = [
> +    python3

Yes, `ebsnvme-id` is a python script, so python is needed at runtime (and not at build time).
