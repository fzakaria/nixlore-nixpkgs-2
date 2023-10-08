From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Allow empty port for listen directive (for unix socket)
Date: Sun, 08 Oct 2023 12:40:31 +0000
Message-ID: <257262.c1752018382@nixpkgs.nixlore.dev>
In-Reply-To: <257262@nixpkgs.nixlore.dev>
References: <257262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257262#issuecomment-1752018382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since nginx defaults to port 80 when the port isn't specified (but the address is), we can change the default for the option to null as well without changing any behaviour.

I would still keep the default of 80 because it is more obvious for people reading the code.
