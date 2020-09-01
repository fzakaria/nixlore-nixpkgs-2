From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cirq: unbreak
Date: Tue, 01 Sep 2020 20:59:23 +0000
Message-ID: <96883.c685129191@nixpkgs.nixlore.dev>
In-Reply-To: <96883@nixpkgs.nixlore.dev>
References: <96883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96883#issuecomment-685129191
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure the perf tests give a lot more validity when packaging (great upstream in a controlled environment). And it might be worthwhile to remove them altogether to ensure less flakey builds.
