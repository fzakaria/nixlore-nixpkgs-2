From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: 1.3.0 -> 1.3.1
Date: Fri, 14 Jul 2023 15:22:43 +0000
Message-ID: <240893.c1636017980@nixpkgs.nixlore.dev>
In-Reply-To: <240893@nixpkgs.nixlore.dev>
References: <240893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240893#issuecomment-1636017980
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it's surprising, given that the release notes explicitly call it "binary compatible release".

Upstream ticket for that CVE still isn't public: https://bugs.chromium.org/p/webp/issues/detail?id=603

So on 23.05 (c05ddc6b138c) I reverted just the .pc change.  For nixpkgs master we should probably fix the individual packages instead.
