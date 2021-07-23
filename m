From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsigrokdecode fails to find Nix python3, falls back to non-nix python
Date: Fri, 23 Jul 2021 06:48:00 +0000
Message-ID: <130927.c885436409@nixpkgs.nixlore.dev>
In-Reply-To: <130927@nixpkgs.nixlore.dev>
References: <130927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130927#issuecomment-885436409
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's libpython that wants the `python3` interpreter. If that's true, I wonder if that be fixed in libpython (abspath to /nix/store/.../bin/python3). But the easier/quicker fix is to wrap pulseview with python3. (Probably the sigrok cli needs the same wrapping.)
