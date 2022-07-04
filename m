From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Mon, 04 Jul 2022 23:42:17 +0000
Message-ID: <179963.rc913296415@nixpkgs.nixlore.dev>
In-Reply-To: <179963.r1027931961@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.r1027931961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r913296415
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/common.nix b/pkgs/development/tools/java/jprofiler/common.nix
> @@ -0,0 +1,90 @@
> [...]
> +  version = options.version;
> +
> +  meta = with lib; {
> +    description = "JProfiler's ${component} helps you resolve performance bottlenecks";
> +    longDescription = ''
> +      JProfiler's ${component} helps you resolve performance bottlenecks,
> +      pin down memory leaks and understand threading issues.
> +    '';

I think there must be a clearer distinction between the "agent" and "ui". Why these are separate packages in the first place?
