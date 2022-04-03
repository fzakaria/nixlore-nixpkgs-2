From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: support cross compile
Date: Sun, 03 Apr 2022 20:00:04 +0000
Message-ID: <167062.c1086938252@nixpkgs.nixlore.dev>
In-Reply-To: <167062@nixpkgs.nixlore.dev>
References: <167062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167062#issuecomment-1086938252
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oops, there's a problem with this - `bin/.mosh-wrapped` now has an unpatched perl shebang line.

perl has to be added to buildInputs too
