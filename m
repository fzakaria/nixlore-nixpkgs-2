From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] systemd: apply patch for CVE-2020-13776
Date: Thu, 18 Jun 2020 18:34:23 +0000
Message-ID: <91048.c646236483@nixpkgs.nixlore.dev>
In-Reply-To: <91048@nixpkgs.nixlore.dev>
References: <91048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91048#issuecomment-646236483
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I agree this is probably desirable, it's 9 patches, and some don't apply cleanly on our 243.7 (which is unfortunately what we have in stable, and they don't see to be backported to systemd-stable/v243-stable branch, as it's too old). Would you be up to creating such a patchset?

I'd need to further dig if the patch inside this PR is enough to fix CVE-2020-13776, or if we need to backport more fixes.

On the other hand, I'm wondering how other stable distros with older systemd versions handle this. Do they just always bump to the most recent major version, or do they maintain a patchset?
