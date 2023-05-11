From: "Dekker1" <Dekker1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: enable gecode and cbc solvers by default
Date: Thu, 11 May 2023 13:12:49 +0000
Message-ID: <228752.c1543986198@nixpkgs.nixlore.dev>
In-Reply-To: <228752@nixpkgs.nixlore.dev>
References: <228752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228752#issuecomment-1543986198
X-GitHub-Login: Dekker1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just looking at this again and noticed that the `gecode.msc` is created in the configuration file, but it should be installed automatically by the Gecode `make install` processes.
