From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notify-py: hardcode paths to aplay and notify-send
Date: Thu, 10 Jun 2021 16:59:14 +0000
Message-ID: <126478.c858787706@nixpkgs.nixlore.dev>
In-Reply-To: <126478@nixpkgs.nixlore.dev>
References: <126478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126478#issuecomment-858787706
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is this a fix or just a preferred method of doing the same thing?

It's preferred cause it doesn't pollute `propagatedNativeBuildInputs`.
I also think `propagatedNativeBuildInputs` was wrong cause they are run-time, not build-time dependencies.
