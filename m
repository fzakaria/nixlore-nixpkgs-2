From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: init at 7.0.7
Date: Thu, 07 Sep 2023 10:07:03 +0000
Message-ID: <253561.rc1318386806@nixpkgs.nixlore.dev>
In-Reply-To: <253561.rc1317306732@nixpkgs.nixlore.dev>
References: <253561@nixpkgs.nixlore.dev> <253561.rc1317306732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253561#discussion_r1318386806
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "juce";
> +  version = "7.0.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "juce-framework";
> +    repo = pname;

Yes exactly, if someone makes an override of the package and changes the `pname` for some reason, the `src` should not be changed
