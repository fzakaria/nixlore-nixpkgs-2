From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesa: spin libgbm into a separate output
Date: Sun, 26 Mar 2023 12:54:32 +0000
Message-ID: <219534.c1484087897@nixpkgs.nixlore.dev>
In-Reply-To: <219534@nixpkgs.nixlore.dev>
References: <219534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219534#issuecomment-1484087897
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually... what should just splitting an output achieve?  Right now `mesa.out` is 2.4 MB and if we removed `lib/*.a` (which are likely not useful), we'd get to 0.4 MB.  I mean yes, libgbm is under 0.1 MB but that doesn't seem a really significant difference in this case.
