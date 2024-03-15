From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtins: 4.4 -> 4.5
Date: Fri, 15 Mar 2024 17:34:55 +0000
Message-ID: <255639.c2000133854@nixpkgs.nixlore.dev>
In-Reply-To: <255639@nixpkgs.nixlore.dev>
References: <255639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255639#issuecomment-2000133854
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mathematica` failures are not due to update, but rather due to the lack of installer script and the fact they are unfree. The only real failure is `compactor`. Noting for future people arriving here: Apparently https://github.com/NixOS/nixpkgs/pull/290931 is needed even for version 4.5. I also reported it upstream at https://github.com/mfontanini/libtins/issues/529 .
