From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: re-enable fortran on aarch64-darwin
Date: Tue, 29 Jun 2021 09:49:13 +0000
Message-ID: <128606.r694822602@nixpkgs.nixlore.dev>
In-Reply-To: <128606@nixpkgs.nixlore.dev>
References: <128606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128606#pullrequestreview-694822602
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Probably, looks like giving more consistency among platforms.

No idea why stackprotector triggers this.  I'd hope that it's about the platform being new and that upstreams will resolve such corner cases over time.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
