From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Dlang update
Date: Sat, 06 Mar 2021 16:38:35 +0000
Message-ID: <115265.rc588902348@nixpkgs.nixlore.dev>
In-Reply-To: <115265.patch.cb319c279423@nixpkgs.nixlore.dev>
References: <115265@nixpkgs.nixlore.dev> <115265.patch.cb319c279423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115265#discussion_r588902348
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cheesecutter/default.nix b/pkgs/applications/audio/cheesecutter/default.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "unstable-2021-02-27";
>  
>    src = fetchFromGitHub {
>      owner = "theyamo";
>      repo = "CheeseCutter";
> -    rev = "68d6518f0e6249a2a5d122fc80201578337c1277";
> -    sha256 = "0xspzjhc6cp3m0yd0mwxncg8n1wklizamxvidrnn21jgj3mnaq2q";
> +    rev = "84450d3614b8fb2cabda87033baab7bedd5a5c98";

lgtm, but does it have to be in this PR or could it be separate?
