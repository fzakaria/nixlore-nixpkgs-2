From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-user-dirs is currently broken (Freedesktop, NixOS desktop)
Date: Fri, 24 Mar 2023 15:29:37 +0000
Message-ID: <221604.c1482997411@nixpkgs.nixlore.dev>
In-Reply-To: <221604@nixpkgs.nixlore.dev>
References: <221604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221604#issuecomment-1482997411
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no inconsistency. The desktop environment is responsible for this so when you are creating your own DE from scratch, you need to make sure to implement all XDG specifications correctly.

Ideally, we would have a documentation section that would help with setting up the XDG baseline but so far nobody found the time to do it.
