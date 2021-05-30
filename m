From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btrfs-progs: build from source, not release tarball
Date: Sun, 30 May 2021 16:31:47 +0000
Message-ID: <124974.c851026402@nixpkgs.nixlore.dev>
In-Reply-To: <124974@nixpkgs.nixlore.dev>
References: <124974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124974#issuecomment-851026402
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well then we might as well fetch binaries since they're protected by a hash too. I'm not talking about the "different run, different result" type of r13y, I mean being able to reproduce the *whole* build, not just a part of it.    

Our packages should be a pure transformation from human-made source code (which is -by definition- not reproducible) to the end-result IMO.
