From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libslirp: fix CVE-2020-29129
Date: Fri, 27 Nov 2020 16:23:00 +0000
Message-ID: <105157.c734906469@nixpkgs.nixlore.dev>
In-Reply-To: <105157@nixpkgs.nixlore.dev>
References: <105157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105157#issuecomment-734906469
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW: QEMU will still be vulnerable, because we are currently using a vendored libslirp version. 

#101608 was going to change that, but didn't happen. Can I pick up those changes? @zowoq
