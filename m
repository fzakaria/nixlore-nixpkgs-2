From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config should not create fileSystems entries for non-legacy ZFS mounts, unless needed by initrd
Date: Wed, 22 Mar 2023 12:35:09 +0000
Message-ID: <219772.c1479495986@nixpkgs.nixlore.dev>
In-Reply-To: <219772@nixpkgs.nixlore.dev>
References: <219772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219772#issuecomment-1479495986
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And as long as you do not attempt to use any other distro on the same
pool, which I did.  I successfully migrated an remote system, previously
RHEL, to NixOS, with legacy mountpoints, on the same ZFS file system.
This would not be possible if I used non-legacy mountpoints instead.  I
know this because I also maintain the RHEL guide.

Yeah, I know, referring to *my experience* is cheap and meaningless, but
just my two cents.

Will Fancher ***@***.***> writes:

> @ne9z That's immaterial to whether or  not `nixos-generate-config` should add `fstab` entries for non-legacy mountpoints. It objectively shouldn't, regardless of your opinion on non-legacy mountpoints.
>
> And FWIW, in *my experience*, non-legacy mountpoints are perfectly fine as long as you keep them out of `fstab`.
>
> -- 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/219772#issuecomment-1479480925
> You are receiving this because you were mentioned.
>
> Message ID: ***@***.***>
