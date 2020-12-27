From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neochat / spectral cleanups
Date: Sun, 27 Dec 2020 09:58:33 +0000
Message-ID: <107700.c751447464@nixpkgs.nixlore.dev>
In-Reply-To: <107700@nixpkgs.nixlore.dev>
References: <107700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107700#issuecomment-751447464
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for cleaning this up! I noticed you dropped kitemmodels, is this not necessary (along with the qt wrap hook)? When I was debugging the missing dependencies this had come up, but I was using stdenv.mkderivation at the time from the original spectral derivation.
