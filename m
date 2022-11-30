From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] func: init at 1.7.0
Date: Wed, 30 Nov 2022 12:31:03 +0000
Message-ID: <197996.rc1035910817@nixpkgs.nixlore.dev>
In-Reply-To: <197996.patch.51a7e74ed810@nixpkgs.nixlore.dev>
References: <197996@nixpkgs.nixlore.dev> <197996.patch.51a7e74ed810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197996#discussion_r1035910817
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/func/default.nix b/pkgs/applications/networking/cluster/func/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    command = "func version";
> +    version = "v${version}";
> +  };
> +
> +  meta = with lib; {
> +    description = "The Knative client library and CLI for creating, building, and deploying Knative Functions";
> +    homepage = "https://github.com/knative/func";
> +    changelog = "https://github.com/knative/func/releases/tag/v${version}";

https://github.com/knative/func/releases/tag/v1.7.0 gives me page not found
