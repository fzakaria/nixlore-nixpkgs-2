From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-tools: init at 11.5.1
Date: Mon, 24 Jan 2022 23:37:58 +0000
Message-ID: <146267.rc791238749@nixpkgs.nixlore.dev>
In-Reply-To: <146267.patch.49156e2d1817@nixpkgs.nixlore.dev>
References: <146267@nixpkgs.nixlore.dev> <146267.patch.49156e2d1817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146267#discussion_r791238749
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/online-judge-tools/default.nix b/pkgs/development/python-modules/online-judge-tools/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, fetchFromGitHub
> +, online-judge-api-client
> +, requests
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "online-judge-tools";
> +  version = "11.5.1";

the two  modules should probably be separate commits, but this PR is ancient, and don't want to cause yet-another-turnaround
