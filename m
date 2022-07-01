From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: disable line-clearing with TERM=dumb
Date: Fri, 01 Jul 2022 19:39:30 +0000
Message-ID: <179027.c1172661991@nixpkgs.nixlore.dev>
In-Reply-To: <179027@nixpkgs.nixlore.dev>
References: <179027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179027#issuecomment-1172661991
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fd 0 is `/dev/null` though, so `[ -t 0 ]` says pipe as well

aah!

patch sent, fingers crossed : )
