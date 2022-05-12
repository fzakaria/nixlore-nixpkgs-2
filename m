From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2690,992} -> {2725,1014}
Date: Thu, 12 May 2022 19:43:42 +0000
Message-ID: <172743.rc871750181@nixpkgs.nixlore.dev>
In-Reply-To: <172743.patch.59a91ce15378@nixpkgs.nixlore.dev>
References: <172743@nixpkgs.nixlore.dev> <172743.patch.59a91ce15378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172743#discussion_r871750181
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
> @@ -146,9 +150,10 @@ stdenv.mkDerivation rec {
>      license = with licenses; [
>        gpl3Plus
>        # Icons

I think we should explain here as well that the license is normally different.
```suggestion
      # Icons. Note that this would be cc0 and cc-by-nd-30 without the "yuzu-free-icons" patch
```
or something like that
