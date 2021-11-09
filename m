From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proj.x86_64-darwin build failing
Date: Tue, 09 Nov 2021 14:52:12 +0000
Message-ID: <142875.c964224284@nixpkgs.nixlore.dev>
In-Reply-To: <142875@nixpkgs.nixlore.dev>
References: <142875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142875#issuecomment-964224284
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking into this. `OPEN_MAX` from `stdio.h` is the canonical source of the maximum number of file descriptors that can be open simultaneously but according to SO it's deprecated on Linux?
