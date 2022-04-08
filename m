From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: fix compiler detection
Date: Fri, 08 Apr 2022 09:19:54 +0000
Message-ID: <167808.c1092640866@nixpkgs.nixlore.dev>
In-Reply-To: <167808@nixpkgs.nixlore.dev>
References: <167808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167808#issuecomment-1092640866
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I went through staging since it's a stdenv rebuild. I think we'll just have to go through the normal flow here? Maybe it could be optionally enabled for darwin and cross for now, but that's still a lot of rebuilds for darwin, so I don't see that helping a lot
