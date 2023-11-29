From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.9-0 -> 1.3.0-0
Date: Wed, 29 Nov 2023 18:14:28 +0000
Message-ID: <254992.c1832458787@nixpkgs.nixlore.dev>
In-Reply-To: <254992@nixpkgs.nixlore.dev>
References: <254992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254992#issuecomment-1832458787
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error on my side with the same offsets running the tests : 
> machine # [    7.771191] systemd-udevd[438]: /nix/store/b86g2g3lm4rn3iw680g2s9gq4ngb0lcs-udev-rules/49-brother-mfp-brscan5-1.0.2-2.rules:17 Invalid key 'SYSFS'.

EDIT : Seems it doesn't matter for the test actually, the test is still not passing but for the same initial reason, the scanner is not appearing in the `scanimage -L` output.

EDIT 2 : How did you figure out those new offsets ?
