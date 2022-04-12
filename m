From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: Simple STL file crashes PrusaSlicer
Date: Tue, 12 Apr 2022 21:00:12 +0000
Message-ID: <168358.c1097212052@nixpkgs.nixlore.dev>
In-Reply-To: <168358@nixpkgs.nixlore.dev>
References: <168358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168358#issuecomment-1097212052
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it with nixpkgs rev b99a66e1ab1090910073a852b071ca8f297f82cf

Using the wxWidgets fork from prusa3d fixes the issue. Will try to write a PR soon.
