From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpwgraph: init at 0.0.9
Date: Sun, 28 Nov 2021 01:17:01 +0000
Message-ID: <147379.rc757829069@nixpkgs.nixlore.dev>
In-Reply-To: <147379.rc757434871@nixpkgs.nixlore.dev>
References: <147379@nixpkgs.nixlore.dev> <147379.rc757434871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147379#discussion_r757829069
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/qpwgraph/default.nix b/pkgs/applications/audio/qpwgraph/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, ...
> +}:
> +
> +mkDerivation rec {
> +  pname = "qpwgraph";
> +  version = "0.0.6";
> +
> +  src = fetchFromGitLab {

With recent github problems this sounds very ironic :^)
