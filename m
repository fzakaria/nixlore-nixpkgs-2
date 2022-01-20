From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose breaks poetry2nix's interpreter
Date: Thu, 20 Jan 2022 09:49:58 +0000
Message-ID: <155835.c1017295599@nixpkgs.nixlore.dev>
In-Reply-To: <155835@nixpkgs.nixlore.dev>
References: <155835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155835#issuecomment-1017295599
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially useful: using latest nixpkgs 21.05 (instead of 21.11), the bug goes away, and `trivial` can be imported. 

https://github.com/teamniteo/big-sur-poetry-test/commit/3a8b74148a8ca5cb5cbfe3704b21633daed42940
