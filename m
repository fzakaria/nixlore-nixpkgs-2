From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad-autoscaler: init at 0.3.3
Date: Fri, 25 Jun 2021 16:54:54 +0000
Message-ID: <128117.rc658907912@nixpkgs.nixlore.dev>
In-Reply-To: <128117.rc658878668@nixpkgs.nixlore.dev>
References: <128117@nixpkgs.nixlore.dev> <128117.rc658878668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128117#discussion_r658907912
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad-autoscaler/default.nix b/pkgs/applications/networking/cluster/nomad-autoscaler/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +      repo = "nomad-autoscaler";
> +      rev = "v${version}";
> +      sha256 = "sha256-bN/U6aCf33B88ouQwTGG8CqARzWmIvXNr5JPr3l8cVI=";
> +    };
> +
> +    vendorSha256 = "sha256-Ls8gkfLyxfQD8krvxjAPnZhf1r1s2MhtQfMMfp8hJII=";
> +
> +    subPackages = [ "." ];

don't believe so, not even the nomad-autoscaler gets built as part of this. And "." should be building everything
