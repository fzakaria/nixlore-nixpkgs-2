From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0
Date: Sun, 26 Nov 2023 15:17:51 +0000
Message-ID: <260538.c1826811156@nixpkgs.nixlore.dev>
In-Reply-To: <260538@nixpkgs.nixlore.dev>
References: <260538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260538#issuecomment-1826811156
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This appears to break the only dependent package, so this PR won't be merged any time soon.

It seems that the jellyfin-ffmpeg is using ffmpeg 6.0, so that is the issue. We need to wait until they update to ffmpeg 6.1 to be able to proceed.
