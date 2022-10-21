From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: add patch to fix build against 6.0 kernel headers
Date: Fri, 21 Oct 2022 06:31:29 +0000
Message-ID: <196146.c1286518716@nixpkgs.nixlore.dev>
In-Reply-To: <196146@nixpkgs.nixlore.dev>
References: <196146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196146#issuecomment-1286518716
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream merged a similar patch in the meantime: https://github.com/nmeum/android-tools/pull/85

They're exactly the same, except they have additional diffs in `usb_close()` and `register_device()`.  I'd expect their patch is more correct, but I haven't _really_ reviewed either.
