From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: don't leak CAP_SYS_NICE
Date: Fri, 19 Aug 2022 23:28:32 +0000
Message-ID: <185579.c1221167854@nixpkgs.nixlore.dev>
In-Reply-To: <185579@nixpkgs.nixlore.dev>
References: <185579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185579#issuecomment-1221167854
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we even still need this capability wrapper, at all?

It was introduced in 1de98e85681e7d1028fe866fa220c05ce1ed842f, together with a patch that removed a setcap at build-time, but that patch was removed in 35f0c972fa53af44413c7e0d1198fcc28fbdaa69.
