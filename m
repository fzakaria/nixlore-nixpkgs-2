From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: switch to ffmpeg_5
Date: Sat, 05 Feb 2022 10:37:49 +0000
Message-ID: <156705.c1030597518@nixpkgs.nixlore.dev>
In-Reply-To: <156705@nixpkgs.nixlore.dev>
References: <156705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156705#issuecomment-1030597518
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of `ffmpegthumbnailer`, I removed all the deprecated functions when I ported it to use ffmpeg4, but upstream hasn't tagged a release since before then. I'll look at the others and submit a PR in a bit.
