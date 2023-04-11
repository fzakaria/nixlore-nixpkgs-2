From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timidity: add enableVorbis option
Date: Tue, 11 Apr 2023 16:08:09 +0000
Message-ID: <201828.c1503687276@nixpkgs.nixlore.dev>
In-Reply-To: <201828@nixpkgs.nixlore.dev>
References: <201828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201828#issuecomment-1503687276
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum. It's not such a surprise to see that the bitrate and the size can be a bit flaky; it was maybe a bit dumb of me to rely on them for my test. Should I maybe just test the duration of the output file? That should be pretty stable.
