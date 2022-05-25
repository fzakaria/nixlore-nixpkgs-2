From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ffmpeg-full` binaries do not run on x86-64 NixOS
Date: Wed, 25 May 2022 12:02:16 +0000
Message-ID: <174334.c1137154497@nixpkgs.nixlore.dev>
In-Reply-To: <174334@nixpkgs.nixlore.dev>
References: <174334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174334#issuecomment-1137154497
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me this should also be impossible, but I have several ideas

- Something with ldd. I don't know how ldd works and if it leaks information ~into the binary~ into the output
- You keep mentioning 21.11, however, the commit https://github.com/NixOS/nixpkgs/commit/41cc1d5d9584103be4108c1815c350e07c807036 is in unstable
- Something with deployment, some error occurred and the wrong files ended up in the wrong place (highly unlikely). Just a wild guess from me since you mentioned that these machines are remote and I guess maybe you are not using the default binary cache
