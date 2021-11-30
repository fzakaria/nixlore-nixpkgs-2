From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] transcribe: 9.0 -> 9.10
Date: Tue, 30 Nov 2021 17:30:54 +0000
Message-ID: <147058.rc759508543@nixpkgs.nixlore.dev>
In-Reply-To: <147058.patch.fbb554fb290b@nixpkgs.nixlore.dev>
References: <147058@nixpkgs.nixlore.dev> <147058.patch.fbb554fb290b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147058#discussion_r759508543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/transcribe/default.nix b/pkgs/applications/audio/transcribe/default.nix
> @@ -1,14 +1,15 @@
> [...]
> -  version = "9.00";
> +  version = "9.10";
>  
>    src = if stdenv.hostPlatform.system == "x86_64-linux" then
>      fetchzip {
> -      url = "https://www.seventhstring.com/xscribe/downlo/xscsetup-9.00.0.tar.gz";
> -      sha256 = "0mgjx0hnps3jmc2d9hkskxbmwcqf7f9jx595j5sc501br1l84sdf";
> +      url = "https://www.seventhstring.com/xscribe/downlo/xscsetup-9.10.0.tar.gz";

```suggestion
      url = "https://www.seventhstring.com/xscribe/downlo/xscsetup-${version}.0.tar.gz";
```
