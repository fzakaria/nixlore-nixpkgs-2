From: "heavyrain266" <heavyrain266@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "river: refactor"
Date: Sun, 02 May 2021 18:02:09 +0000
Message-ID: <121405.c830847331@nixpkgs.nixlore.dev>
In-Reply-To: <121405@nixpkgs.nixlore.dev>
References: <121405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121405#issuecomment-830847331
X-GitHub-Login: heavyrain266
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will just add runHook after next update, for now just DESTDIR creates folder with manpages and 3 binaries in river derivation folder, without it won't work and that one mentioned in zig's github is included in nightly build where we are using 0.7.1 which is stable and miss a lot of features
