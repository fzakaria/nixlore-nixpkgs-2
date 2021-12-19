From: "ferdnyc" <ferdnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A list of packages that grep for "python2"
Date: Sun, 19 Dec 2021 20:01:25 +0000
Message-ID: <148779.c997452089@nixpkgs.nixlore.dev>
In-Reply-To: <148779@nixpkgs.nixlore.dev>
References: <148779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-997452089
X-GitHub-Login: ferdnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `hplip`	`pkgs/misc/drivers/hplip/3.16.11.nix`

This is "soooorta" a false positive, or at least it's probably due to the old version being packaged. Fedora [is currently at 3.21.2](https://src.fedoraproject.org/rpms/hplip), which at least "tries" to use python3. Unfortunately, its configure script c*cks it up, so among the more than **FIFTY**(!) patches Fedora have been applying to the build is [this one](https://src.fedoraproject.org/rpms/hplip/blob/rawhide/f/hplip-configure-python.patch) that fixes its configure-time Python3 detection.
