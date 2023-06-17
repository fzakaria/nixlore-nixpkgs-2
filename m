From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Sat, 17 Jun 2023 18:00:25 +0000
Message-ID: <216003.rc1233103482@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1215047424@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1215047424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1233103482
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +mkDerivation rec {
> +  pname = "input-leap";
> +  version = "unstable-2023-05-24";
> +
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;

I'm a bit confused as to why we should duplicate this string literal instead of using the name it already has — would you care to offer some explanations for your less obvious suggestions?
