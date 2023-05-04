From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch: 25.5.1 -> 25.6.2
Date: Thu, 04 May 2023 09:23:13 +0000
Message-ID: <229680.c1534383519@nixpkgs.nixlore.dev>
In-Reply-To: <229680@nixpkgs.nixlore.dev>
References: <229680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229680#issuecomment-1534383519
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Get 404 when building (probably the icons?)
> 
> ```
> error: builder for '/nix/store/5f10byxw2v9bvb5qqk40f87zp6bbwxvd-source.drv' failed with exit code 1;
>        last 13 log lines:
>        > exporting https://github.com/itchio/itch.git (rev v25.6.2) into /nix/store/na4nj8r1bzfalhq1j99pxz66r4aq9jpf-source
>        > Initialized empty Git repository in /nix/store/na4nj8r1bzfalhq1j99pxz66r4aq9jpf-source/.git/
>        > fatal: couldn't find remote ref refs/tags/v25.6.2
>        > remote: Enumerating objects: 110, done.
>        > remote: Counting objects: 100% (110/110), done.
>        > remote: Compressing objects: 100% (92/92), done.
>        > remote: Total 110 (delta 0), reused 77 (delta 0), pack-reused 0
>        > Receiving objects: 100% (110/110), 23.58 KiB | 23.58 MiB/s, done.
>        > From https://github.com/itchio/itch
>        >  * branch            HEAD       -> FETCH_HEAD
>        > fatal: Not a valid object name
>        > Unrecognized git object type:
>        > Unable to checkout refs/tags/v25.6.2 from https://github.com/itchio/itch.git.
>        For full logs, run 'nix log /nix/store/5f10byxw2v9bvb5qqk40f87zp6bbwxvd-source.drv'.
> error: 1 dependencies of derivation '/nix/store/1wdifp3fvgaxqpcl8f22sh2zam6k5dqs-itch-25.6.2.drv' failed to build
> ```

Could not reproduce, even after deleting the gc root and `nix-collect-garbage`
