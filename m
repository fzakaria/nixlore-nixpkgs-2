From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ChowPhaser: init at 1.1.1
Date: Sat, 16 Apr 2022 14:14:23 +0000
Message-ID: <162097.rc851632121@nixpkgs.nixlore.dev>
In-Reply-To: <162097.rc851565737@nixpkgs.nixlore.dev>
References: <162097@nixpkgs.nixlore.dev> <162097.rc851565737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162097#discussion_r851632121
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ChowPhaser/default.nix b/pkgs/applications/audio/ChowPhaser/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "jatinchowdhury18";
> +    repo = "ChowPhaser";
> +    rev = "v${version}";
> +    sha256 = "sha256-9wo7ZFMruG3QNvlpILSvrFh/Sx6J1qnlWc8+aQyS4tQ=";
> +    fetchSubmodules = true;

What does devendor mean?
