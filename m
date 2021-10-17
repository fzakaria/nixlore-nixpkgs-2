From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: add aarch64-linux to platforms
Date: Sun, 17 Oct 2021 09:06:03 +0000
Message-ID: <141915.rc730381197@nixpkgs.nixlore.dev>
In-Reply-To: <141915.rc730360857@nixpkgs.nixlore.dev>
References: <141915@nixpkgs.nixlore.dev> <141915.rc730360857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141915#discussion_r730381197
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/github-runner/deps.nix b/pkgs/development/tools/continuous-integration/github-runner/deps.nix
> @@ -18,6 +18,11 @@ in
>      version = "3.1.19";
>      sha256 = "19z4zrchaxcz0a33c33n1qd11z9khj4323nfzsbzah0xxkkj8ka8";
>    })
> +  (fetchNuGet {
> +    name = "microsoft.aspnetcore.app.runtime.linux-arm64";

I don't think so. When I initially packaged `github-runner`, I used a semi-automatic script, adapted from another .NET package (for example, [`WasabiBackend`](https://github.com/NixOS/nixpkgs/blob/ff9d9c338734708d3b421516cd0f8618eb3f1ace/pkgs/applications/blockchains/wasabibackend/create_deps.sh)). It was a mess and I wanted to implement a proper update script as soon as it becomes necessary.
