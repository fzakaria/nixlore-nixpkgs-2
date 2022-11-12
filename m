From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 5.2.0 -> 5.3.1
Date: Sat, 12 Nov 2022 13:52:34 +0000
Message-ID: <197394.c1312482723@nixpkgs.nixlore.dev>
In-Reply-To: <197394@nixpkgs.nixlore.dev>
References: <197394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197394#issuecomment-1312482723
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're under time pressure I think it would be perfectly valid to skip that test on darwin. The only real danger from exposing internal symbols is if some consumer library starts depending on them, and someone doing that just because _our_ package on darwin happens to do that seems fairly remote.
