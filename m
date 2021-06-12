From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 102: ffmpeg-4.3.2: 1 advisory [8.8]
Date: Sat, 12 Jun 2021 12:06:25 +0000
Message-ID: <124623.c860044543@nixpkgs.nixlore.dev>
In-Reply-To: <124623@nixpkgs.nixlore.dev>
References: <124623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124623#issuecomment-860044543
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a strong suspicion that the version information in this CVE is bogus and there was never a version released with this vulnerability.

If I'm right, the vulnerability was introduced in https://github.com/FFmpeg/FFmpeg/commit/9c0beaf0d3bb72f6e83b3b155a598a9ec28c8468 and fixed a couple of weeks later in https://github.com/FFmpeg/FFmpeg/commit/d6f293353c94c7ce200f6e0975ae3de49787f91f due to being reported as https://trac.ffmpeg.org/ticket/8845
