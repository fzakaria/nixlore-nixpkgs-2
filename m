From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshuttle: 1.0.3 -> 1.0.5
Date: Mon, 19 Jul 2021 17:44:39 +0000
Message-ID: <130474.c882737284@nixpkgs.nixlore.dev>
In-Reply-To: <130474@nixpkgs.nixlore.dev>
References: <130474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130474#issuecomment-882737284
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Breaks the telepresence package. @offlinehacker @onsails @MasseGuillaume

Fixed by not backporting https://github.com/sshuttle/sshuttle/commit/c06581cf83fdbf34269a3a3b42daa28b55ae4129. (Why does telepresence override + pin a custom sshuttle version?)
