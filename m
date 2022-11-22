From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyuv: fix libyuv.so not linking against libjpeg
Date: Tue, 22 Nov 2022 22:43:10 +0000
Message-ID: <201857.c1324333281@nixpkgs.nixlore.dev>
In-Reply-To: <201857@nixpkgs.nixlore.dev>
References: <201857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201857#issuecomment-1324333281
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a good fix. Can you also send the fix upstream if possible?

`target_link_libraries( yuvconvert ${JPEG_LIBRARY} )` might become redundant as a result but I'm not a `cmake` expert.
