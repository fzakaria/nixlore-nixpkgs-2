From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Sat, 23 Apr 2022 17:01:23 +0000
Message-ID: <89380.c1107534660@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-1107534660
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In many cases (especially mass-rebuilds) the diffs will be very small

future goal: also optimize the non-trivial cases
see [courgette](https://github.com/chromium/chromium/blob/main/courgette/description.md#adjust) &rarr; run diff/patch on decompiled binaries, to produce [10x smaller diffs](https://www.chromium.org/developers/design-documents/software-updates-courgette/)
