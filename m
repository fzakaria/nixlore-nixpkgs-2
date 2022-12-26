From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.go gccgo bootstrap
Date: Mon, 26 Dec 2022 03:25:45 +0000
Message-ID: <207681.c1364844859@nixpkgs.nixlore.dev>
In-Reply-To: <207681@nixpkgs.nixlore.dev>
References: <207681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207681#issuecomment-1364844859
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gccgo 12.2.0 has functionality equivalent to go version 1.18 

How sustainable will this be going forward when go upstream starts bumping the bootstrap version? IIRC they are planning to switch to bootstrap x from x -2,  e.g 1.22 requires a 1.20 bootstrap.
