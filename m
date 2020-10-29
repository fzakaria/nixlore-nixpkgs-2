From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Bad file descriptor" and "Too many open files"
Date: Thu, 29 Oct 2020 01:05:46 +0000
Message-ID: <101459.c718295142@nixpkgs.nixlore.dev>
In-Reply-To: <101459@nixpkgs.nixlore.dev>
References: <101459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101459#issuecomment-718295142
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, building texlive on Ubuntu also caused this error, and I was able to fix it by increasing the soft limit on number of open file descriptors using `ulimit -n 500000` (1024 by default). But I am using single-user install on my Ubuntu box so the fix will likely not apply to NixOS.
