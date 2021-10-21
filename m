From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need guidance for fixing dict network dictionary lookup for users properly.
Date: Thu, 21 Oct 2021 16:38:02 +0000
Message-ID: <142363.c948788041@nixpkgs.nixlore.dev>
In-Reply-To: <142363@nixpkgs.nixlore.dev>
References: <142363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142363#issuecomment-948788041
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we have a module for it `services.dictd.enable`

@peterhoeg i see that you added `"--sysconfdir=/etc"` in #94050
