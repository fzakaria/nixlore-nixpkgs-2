From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tblite: init at 0.3.0
Date: Thu, 16 Mar 2023 15:30:31 +0000
Message-ID: <221291.c1472203349@nixpkgs.nixlore.dev>
In-Reply-To: <221291@nixpkgs.nixlore.dev>
References: <221291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221291#issuecomment-1472203349
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Integer mismatch errors in Fortran ... meh. Could very well be a faulty kind signature of variable definitions. They may very well depend on the architecture and compiler. While this is most likely an upstream bug (and maybe should be fixed?), I consider simply removing the aarch64 support in meta for now?
