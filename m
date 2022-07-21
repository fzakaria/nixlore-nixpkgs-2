From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Thu, 21 Jul 2022 14:54:35 +0000
Message-ID: <179963.rc926778670@nixpkgs.nixlore.dev>
In-Reply-To: <179963.patch.26fc203d4056@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.patch.26fc203d4056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r926778670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -1,45 +1,45 @@
> [...]
> +  version = artefacts.version;
> +
>    meta = with lib; {
> -    description = "JProfiler's intuitive UI helps you resolve performance bottlenecks";
> +    description = "JProfiler's ${component} helps you resolve performance bottlenecks";
>      longDescription = ''
> -      JProfiler's intuitive UI helps you resolve performance bottlenecks,
> +      JProfiler's ${component} helps you resolve performance bottlenecks,

I don't think we should substitute the descriptions.
