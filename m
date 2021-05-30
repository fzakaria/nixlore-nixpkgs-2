From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] lz4: patch CVE-2021-3520 and null pointer dereference
Date: Sun, 30 May 2021 18:23:50 +0000
Message-ID: <124976.c851040959@nixpkgs.nixlore.dev>
In-Reply-To: <124976@nixpkgs.nixlore.dev>
References: <124976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124976#issuecomment-851040959
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds doable fast.  The branch will wait for x86_64-darwin now in any case, and in the current state I don't think this patch will slow it down (or the subsequent official release).
