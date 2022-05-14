From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sptlrx: add changelog meta attribute
Date: Sat, 14 May 2022 02:52:09 +0000
Message-ID: <172884.rc872917980@nixpkgs.nixlore.dev>
In-Reply-To: <172884.patch.def7eb2e59a5@nixpkgs.nixlore.dev>
References: <172884@nixpkgs.nixlore.dev> <172884.patch.def7eb2e59a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172884#discussion_r872917980
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sptlrx/default.nix b/pkgs/applications/audio/sptlrx/default.nix
> @@ -24,7 +24,9 @@ buildGoModule rec {
>    meta = with lib; {
>      description = "Spotify lyrics in your terminal";
>      homepage = "https://github.com/raitonoberu/sptlrx";
> +    changelog = "https://github.com/raitonoberu/sptlrx/releases/tag/v${version}";
>      license = licenses.mit;
>      maintainers = with maintainers; [ MoritzBoehme ];
> +    platforms = platforms.linux ++ platforms.darwin;

This is the default for buildGoModule, we no longer recommend setting this if the default platform works (#153464).

https://github.com/NixOS/nixpkgs/blob/b76ad2c88075cddd690d7e58d489867fedcbf8db/pkgs/development/go-modules/generic/default.nix#L273

```suggestion
```
