From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roxterm: 3.7.5 -> 3.11.1
Date: Sat, 13 Nov 2021 08:40:32 +0000
Message-ID: <145659.rc748699202@nixpkgs.nixlore.dev>
In-Reply-To: <145659.patch.ef73f580b8cb@nixpkgs.nixlore.dev>
References: <145659@nixpkgs.nixlore.dev> <145659.patch.ef73f580b8cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145659#discussion_r748699202
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/roxterm/default.nix b/pkgs/applications/terminal-emulators/roxterm/default.nix
> @@ -6,25 +6,15 @@
> [...]
> +    sha256 = "1n7588bl83sp51jwjq97f526c7fkh0kq90idw3nayb4zmi530irx";
>    };
>  
> -  patches = [
> -    # This is the commit directly after v3.7.5.  It is needed to get roxterm to
> -    # build correctly.  It can be removed when v3.7.6 (or v3.8.0) has been
> -    # released.
> -    (fetchpatch {

It will be nice to remove `fetchpatch` from args (line 1) as it is no longer used.
