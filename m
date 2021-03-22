From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.a4ksubtitles: init at 2.3.0
Date: Mon, 22 Mar 2021 11:18:05 +0000
Message-ID: <117163.rc598626758@nixpkgs.nixlore.dev>
In-Reply-To: <117163.rc598400041@nixpkgs.nixlore.dev>
References: <117163@nixpkgs.nixlore.dev> <117163.rc598400041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117163#discussion_r598626758
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/a4ksubtitles/default.nix b/pkgs/applications/video/kodi-packages/a4ksubtitles/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "a4ksubtitles";
> +  namespace = "service.subtitles.a4ksubtitles";
> +  version = "2.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "a4k-openproject";
> +    repo = "a4kSubtitles";
> +    rev = "9855352a7ddd47f900f20601a366fd1ee83b9495";

Nice catch. I didn't notice that on the release page. Will investigate. Thanks.
