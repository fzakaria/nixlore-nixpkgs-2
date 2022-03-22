From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.2.0 -> 7.0.0
Date: Tue, 22 Mar 2022 19:36:11 +0000
Message-ID: <165291.c1075556055@nixpkgs.nixlore.dev>
In-Reply-To: <165291@nixpkgs.nixlore.dev>
References: <165291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165291#issuecomment-1075556055
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm intel-only, so I defer to you all re M1 testing...

The `utimensat` patch shouldn't hurt anything, so I don't think there's a problem with leaving that in in general. Is the overall plan to just `fetchpatch, revert` all the new clipboard and incompatible macOS stuff until it builds?
