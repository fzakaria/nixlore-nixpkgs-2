From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddosify: 0.8.0 -> 0.8.1
Date: Tue, 26 Jul 2022 06:00:17 +0000
Message-ID: <182773.rc929554435@nixpkgs.nixlore.dev>
In-Reply-To: <182773.rc928466516@nixpkgs.nixlore.dev>
References: <182773@nixpkgs.nixlore.dev> <182773.rc928466516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182773#discussion_r929554435
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ddosify/default.nix b/pkgs/development/tools/ddosify/default.nix
> @@ -2,20 +2,22 @@
> [...]
>  
>    vendorSha256 = "sha256-mq82KNa01gHvW+RUREra+ysaJ1YWIwX0v/uYMxmFN4M=";
>  
>    ldflags = [
>      "-s -w"
>      "-X main.GitVersion=${version}"
> +    "-X main.GitCommit=${version}"
> +    "-X main.BuildDate=1970-01-01T00:00:00"

Sorry, I deleted my comment, I was wrong, you don't actually have to split them :(
