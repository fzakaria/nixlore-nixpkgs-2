From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch with `You are missing the following 32-bit libraries, and Steam may not run: libc.so.6`
Date: Sat, 27 Feb 2021 11:53:50 +0000
Message-ID: <108163.c787061451@nixpkgs.nixlore.dev>
In-Reply-To: <108163@nixpkgs.nixlore.dev>
References: <108163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108163#issuecomment-787061451
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't you need
`programs.steam.enable = true;`
