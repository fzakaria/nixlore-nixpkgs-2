From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx: 1.1.181 -> 1.1.213
Date: Fri, 12 Aug 2022 17:32:58 +0000
Message-ID: <185617.c1213353361@nixpkgs.nixlore.dev>
In-Reply-To: <185617@nixpkgs.nixlore.dev>
References: <185617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185617#issuecomment-1213353361
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sbruder Could you try adding `ffmpeg` to `runtimeDeps` and see if that works? It should have the same effect as adding to `LD_LIBRARY_PATH`. Also for future reference, it would be nice to figure out when Ryujinx stopped using the ffmpeg CLI.
