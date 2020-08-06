From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyp2mat: init at 0.0.17
Date: Thu, 06 Aug 2020 16:52:29 +0000
Message-ID: <94765.rc466549808@nixpkgs.nixlore.dev>
In-Reply-To: <94765.rc466142799@nixpkgs.nixlore.dev>
References: <94765@nixpkgs.nixlore.dev> <94765.rc466142799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94765#discussion_r466549808
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/hyp2mat/default.nix b/pkgs/applications/science/electronics/hyp2mat/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "hyp2mat";
> +  version = "0.0.17";
> +
> +  src = fetchFromGitHub {
> +    owner = "koendv";
> +    repo = "hyp2mat";
> +    rev = version;

I've gone ahead and made the other change and pushed it up. I'm holding off on this one until I hear back from you. If you know it's the right thing to do, I'm happy to make the change. But, I am curious to know why my build still appears to work. Moreover, I've been [told to do the opposite](https://github.com/NixOS/nixpkgs/pull/92879#pullrequestreview-446830865) in the past. [Here](https://github.com/whitequark/libfx2/releases) are the releases for that library.
