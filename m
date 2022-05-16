From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iso_gnome closure increased by almost 1G and output size by 200M
Date: Mon, 16 May 2022 19:08:08 +0000
Message-ID: <172639.c1128034419@nixpkgs.nixlore.dev>
In-Reply-To: <172639@nixpkgs.nixlore.dev>
References: <172639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172639#issuecomment-1128034419
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some have been implemented, but I'm afraid those were optimized-out by squashfs already.  (mesa driver hardlinks, firmware compression)

I think my current favorite would be
> speech-dispatcher-0.11.1 pulls in multiple speech systems, including mbrola-3.3 at 677 MB and flite-2.2 at 64 MB; do we need them all?

(that's the bump around a year ago in the graph, IIRC)
