From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avalonia-ilspy: Init at 7.2-rc
Date: Wed, 20 Jul 2022 11:28:23 +0000
Message-ID: <182196.rc925492185@nixpkgs.nixlore.dev>
In-Reply-To: <182196.patch.41b32f6abae0@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev> <182196.patch.41b32f6abae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196#discussion_r925492185
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ilspy/default.nix b/pkgs/applications/misc/ilspy/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  description = ".NET assembly browser and decompiler.";
> +
> +  owner = "icsharpcode";
> +  repo = "AvaloniaILSpy";
> +
> +  src = fetchzip {
> +    url = "https://github.com/${owner}/${repo}/releases/download/v${version}/Linux.x64.Release.zip";
> +    sha256 = "sha256:1crf0ng4l6x70wjlz3r6qw8l166gd52ys11j7ilb4nyy3mkjxk11";

```suggestion
    sha256 = "1crf0ng4l6x70wjlz3r6qw8l166gd52ys11j7ilb4nyy3mkjxk11";
```
