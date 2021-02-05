From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmtc: init at 0.2.12
Date: Fri, 05 Feb 2021 19:50:56 +0000
Message-ID: <112070.rc571212425@nixpkgs.nixlore.dev>
In-Reply-To: <112070.patch.913130b33954@nixpkgs.nixlore.dev>
References: <112070@nixpkgs.nixlore.dev> <112070.patch.913130b33954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112070#discussion_r571212425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mmtc/default.nix b/pkgs/applications/audio/mmtc/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1raan98cljgw68zar490v01iqa8z8kk0if3j01b911j9rilir70r";
> +  };
> +  cargoSha256 = "1mx1d7bfxgyms91xah4hg28npsadqm5amkvmih3fp1gvmg6kqwrd";
> +  meta = with lib; {
> +    description =
> +      "Minimal mpd terminal client that aims to be simple yet highly configurable";

```suggestion
  version = "0.2.9";

  src = fetchFromGitHub {
    owner = "figsoda";
    repo = pname;
    rev = "v${version}";
    sha256 = "1raan98cljgw68zar490v01iqa8z8kk0if3j01b911j9rilir70r";
  };

  cargoSha256 = "1mx1d7bfxgyms91xah4hg28npsadqm5amkvmih3fp1gvmg6kqwrd";

  meta = with lib; {
    description = "Minimal mpd terminal client that aims to be simple yet highly configurable";
```
