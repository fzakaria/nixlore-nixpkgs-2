From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zf: init at 0.8.0
Date: Sat, 25 Mar 2023 02:11:45 +0000
Message-ID: <222580.rc1148252115@nixpkgs.nixlore.dev>
In-Reply-To: <222580.rc1145371267@nixpkgs.nixlore.dev>
References: <222580@nixpkgs.nixlore.dev> <222580.rc1145371267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222580#discussion_r1148252115
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zf/default.nix b/pkgs/tools/misc/zf/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "zf";
> +  version = "0.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "natecraddock";
> +    repo = pname;
> +    rev = version;

you're right, I misunderstood, thanks for the explanation
