From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codeberg-cli: Init at 0.3.5
Date: Mon, 19 Jun 2023 19:07:41 +0000
Message-ID: <215987.rc1234378990@nixpkgs.nixlore.dev>
In-Reply-To: <215987.rc1234258548@nixpkgs.nixlore.dev>
References: <215987@nixpkgs.nixlore.dev> <215987.rc1234258548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215987#discussion_r1234378990
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/codeberg-cli/default.nix b/pkgs/applications/version-management/codeberg-cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "0.3.5";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "RobWalt";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-KjH78yqfZoN24TBYyFZuxf7z9poRov0uFYQ8+eq9p/o=";

Sure!
