From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: Add builtin support for browser source
Date: Sun, 01 Nov 2020 12:16:38 +0000
Message-ID: <99284.rc515614773@nixpkgs.nixlore.dev>
In-Reply-To: <99284.patch.cbcb8418746e@nixpkgs.nixlore.dev>
References: <99284@nixpkgs.nixlore.dev> <99284.patch.cbcb8418746e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99284#discussion_r515614773
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -44,8 +45,9 @@ in mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "obsproject";
>      repo = "obs-studio";
> -    rev = version;
> +    rev = "refs/tags/${version}";
>      sha256 = "1d502f80whh686mvq0yn6zpa5nvmnlzxwp5sjz43vpbbvhpbrdqj";

```suggestion
    sha256 = "vMrPMuZPeFefpbtQykeWifLBkhkSM47tDPid5cU3xa0=";
```
something changed the hash and this didn't get attention because we both had the old version in cache probably.
