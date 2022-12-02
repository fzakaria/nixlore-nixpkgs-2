From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `openjdk17` FTBFS on WSL2 specifically
Date: Fri, 02 Dec 2022 19:53:59 +0000
Message-ID: <204152.c1335765061@nixpkgs.nixlore.dev>
In-Reply-To: <204152@nixpkgs.nixlore.dev>
References: <204152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204152#issuecomment-1335765061
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing here is that they see WSL and automatically assume we're cross-compiling to a Windows target, which we're not. We can patch this out, or maybe we can force it to not cross-compile somehow, or maybe we can make `uname` lie.
