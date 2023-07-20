From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop 1.11.35 broken due to shader compilation issues
Date: Thu, 20 Jul 2023 14:59:17 +0000
Message-ID: <244486.c1644083536@nixpkgs.nixlore.dev>
In-Reply-To: <244486@nixpkgs.nixlore.dev>
References: <244486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244486#issuecomment-1644083536
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this must be the mesa 22.1.3 update then and pruning the now incompatible shader cache is probably the best way forward.
