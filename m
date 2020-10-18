From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netatalk pulls in X11, even with environment.noXlibs
Date: Sun, 18 Oct 2020 19:25:25 +0000
Message-ID: <100997.c711402472@nixpkgs.nixlore.dev>
In-Reply-To: <100997@nixpkgs.nixlore.dev>
References: <100997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100997#issuecomment-711402472
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xlibs do not seem to be needed for pycairo itself, opened #101022. Of course, cairo still needs x11.
