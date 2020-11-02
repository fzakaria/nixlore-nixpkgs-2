From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Timekeeper gtk app
Date: Mon, 02 Nov 2020 03:59:06 +0000
Message-ID: <102265.rc515729408@nixpkgs.nixlore.dev>
In-Reply-To: <102265.patch.66229110d15e@nixpkgs.nixlore.dev>
References: <102265@nixpkgs.nixlore.dev> <102265.patch.66229110d15e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102265#discussion_r515729408
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timekeeper/default.nix b/pkgs/applications/office/timekeeper/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "timekeeper";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "bburdette";
> +    repo = "TimeKeeper";
> +    rev = "v1.0";

You can use `rev = "v${version}";` for easier updating.
