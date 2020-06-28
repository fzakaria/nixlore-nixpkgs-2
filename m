From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse-mat: init at 1.10.0.20200225
Date: Sun, 28 Jun 2020 17:57:33 +0000
Message-ID: <91700.rc446679529@nixpkgs.nixlore.dev>
In-Reply-To: <91700.patch.f1d45b6be7b6@nixpkgs.nixlore.dev>
References: <91700@nixpkgs.nixlore.dev> <91700.patch.f1d45b6be7b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91700#discussion_r446679529
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/eclipse-mat/default.nix b/pkgs/development/tools/eclipse-mat/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "The Eclipse Memory Analyzer is a fast and feature-rich Java heap analyzer that helps you find memory leaks and reduce memory consumption";
> +    longDescription = ''
> +        Use the Memory Analyzer to analyze productive heap dumps with hundreds of millions of objects, quickly calculate the retained sizes of objects, see who is preventing the Garbage Collector from collecting objects, run a report to automatically extract leak suspects.

Avoid having too long lines. Usually 80 characters is fine.
