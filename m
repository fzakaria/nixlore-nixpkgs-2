From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkFlutterApp does not respect preBuild and preInstall
Date: Sun, 01 Jan 2023 16:13:52 +0000
Message-ID: <208634.c1368479331@nixpkgs.nixlore.dev>
In-Reply-To: <208634@nixpkgs.nixlore.dev>
References: <208634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208634#issuecomment-1368479331
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case, you should be able to set `sourceRoot` to make this work; the preBuild hook isn't run for the deps fixed-output-derivation (FOD) step, and it's difficult to say that it should be.
