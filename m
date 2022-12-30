From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running android-studio within a FHS environment appears to change symlinks within the FHS environment
Date: Fri, 30 Dec 2022 23:14:22 +0000
Message-ID: <208282.c1368119965@nixpkgs.nixlore.dev>
In-Reply-To: <208282@nixpkgs.nixlore.dev>
References: <208282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208282#issuecomment-1368119965
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I think is happening is that `android-studio` is packaged so that it runs in its own fhs user environment. Currently looking at way to get android studio to run out of the user-environment that I have prepared or to overlay my changes into the `android-studio` user environment.
