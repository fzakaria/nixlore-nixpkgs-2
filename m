From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2 and python3: build unoptimized bytecode again
Date: Fri, 30 Jul 2021 07:08:34 +0000
Message-ID: <120858.c889680892@nixpkgs.nixlore.dev>
In-Reply-To: <120858@nixpkgs.nixlore.dev>
References: <120858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120858#issuecomment-889680892
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> all that's keeping us from fully reproducible builds is an upstream bug: frozensets lose order when serialized

Cool, I wasn't aware this was pinned down yet! So this is https://bugs.python.org/issue37596 ?
