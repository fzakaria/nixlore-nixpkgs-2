From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: Simple STL file crashes PrusaSlicer
Date: Tue, 12 Apr 2022 04:32:11 +0000
Message-ID: <168358.c1095997715@nixpkgs.nixlore.dev>
In-Reply-To: <168358@nixpkgs.nixlore.dev>
References: <168358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168358#issuecomment-1095997715
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe caused by https://github.com/wxWidgets/wxWidgets/issues/19288

Maybe backport that change, or use the prusa-slicer wxWidget fork.
