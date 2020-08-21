From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update ROCm to 3.7.0
Date: Fri, 21 Aug 2020 07:32:10 +0000
Message-ID: <95489.c678091724@nixpkgs.nixlore.dev>
In-Reply-To: <95489@nixpkgs.nixlore.dev>
References: <95489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95489#issuecomment-678091724
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, you made this upgrade fast, and made overall improvements while doing it! The integration of image support isn't even mentioned in the ROCm 3.7 release notes, which is sort of shocking given how long it's been sparking Issues on their repositories (an [example](https://github.com/RadeonOpenCompute/ROCm-OpenCL-Runtime/issues/59) that remains open).

Everything looks good to me, but I haven't yet ported the diffs to the overlay to push it through CI there.
