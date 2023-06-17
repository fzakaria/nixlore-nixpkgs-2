From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jenkins-job-builder
Date: Sat, 17 Jun 2023 18:56:11 +0000
Message-ID: <238226.c1595830926@nixpkgs.nixlore.dev>
In-Reply-To: <238226@nixpkgs.nixlore.dev>
References: <238226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238226#issuecomment-1595830926
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's caused by https://github.com/NixOS/nixpkgs/commit/451c63214766d3bb8d078620cff4dc74463c5bc8 ("python310Packages.setuptools: 65.0.3 -> 67.4.0") [...]

Yes. Confirmed by git bisect. CC @mweinelt.
