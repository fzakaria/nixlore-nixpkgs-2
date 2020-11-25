From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Wed, 25 Nov 2020 13:43:35 +0000
Message-ID: <89793.c733714297@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-733714297
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A quick look at the Hydra jobset shows that Qt 5.14, specifically qtlocation-5.14.2, needs fixing. Mutter as well.

I think a lot of job failure is due to the branch being based on staging.
Most of the jobs that fail here fail on staging too. The thing is I wont compile all staging to compare the jobs that fail.
