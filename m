From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbpf: Use kernel sources instead of mirror
Date: Tue, 31 May 2022 18:32:05 +0000
Message-ID: <175622.c1142512278@nixpkgs.nixlore.dev>
In-Reply-To: <175622@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622#issuecomment-1142512278
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it is now, this is effectively a downgrade from 0.7.0 to 0.5.0, according to `*.pc`.  But each package (or the default) can be easily switched to whatever `linuxPackages*.libbpf`.

Maybe there's some disadvantage to this shift.  AFAIK other distros more often switched the other way to this standalone repo.
