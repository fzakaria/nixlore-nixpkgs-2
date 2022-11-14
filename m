From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: Drop unneeded dependencies
Date: Mon, 14 Nov 2022 20:29:55 +0000
Message-ID: <198546.c1314341792@nixpkgs.nixlore.dev>
In-Reply-To: <198546@nixpkgs.nixlore.dev>
References: <198546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198546#issuecomment-1314341792
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you describe the reason why you think minimizing dependencies is desirable?

Doing it this way has the cost of extra code to maintain and if some other package on your system depends on non-minimized libftdi1, you will have two different libftdi1 derivations in the closure.
