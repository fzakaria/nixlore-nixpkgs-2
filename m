From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pixcat: init at 0.1.4
Date: Mon, 07 Mar 2022 17:08:33 +0000
Message-ID: <162556.c1060919289@nixpkgs.nixlore.dev>
In-Reply-To: <162556@nixpkgs.nixlore.dev>
References: <162556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162556#issuecomment-1060919289
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python libraries are built for all supported python versions

Since pixcat is a cli tool as well as a library it should also be in `all-packages.nix`

`pixcat = with python3Packages; toPythonApplication pixcat;`

i will check out the failure once i am on a computer
