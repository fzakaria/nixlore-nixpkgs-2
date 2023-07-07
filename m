From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Fri, 07 Jul 2023 12:54:12 +0000
Message-ID: <239389.c1625374687@nixpkgs.nixlore.dev>
In-Reply-To: <239389@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#issuecomment-1625374687
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What VT does the greeter end up on then? 7?

It says `Using VT 7` but I haven't checked what it uses actually. I don't really care as long as it fixes sddm launch after all. sddm has multiple functions to get the VT number, so I can imagine allocated SDDM_INITIAL_VT blocks it from start even though it would actually allocate a new VT when starting the greeter.
