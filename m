From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: build without jit by default
Date: Thu, 15 Apr 2021 02:22:32 +0000
Message-ID: <119506.rc613712574@nixpkgs.nixlore.dev>
In-Reply-To: <119506@nixpkgs.nixlore.dev>
References: <119506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119506#discussion_r613712574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12011,6 +12011,7 @@ in
>  
>    ruby = ruby_2_6;
>    rubyPackages = rubyPackages_2_6;
> +  rubyWithJit = ruby.override { jitSupport = true; };

Not sure if we need this at all.
