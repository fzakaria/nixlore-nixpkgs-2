From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Barrier is unmaintained - alternative is available
Date: Sun, 09 Jun 2024 15:48:41 +0000
Message-ID: <194432.c2156662244@nixpkgs.nixlore.dev>
In-Reply-To: <194432@nixpkgs.nixlore.dev>
References: <194432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194432#issuecomment-2156662244
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Input Leap on NixOS is not functioning correctly. This issue is not yet complete.

The issue is that `libportal` doesn't have the correct D-Bus interface, whereas other distros like the Fedora COPR do. Input Leap has not yet had a stable release. I do not feel comfortable releasing Git builds on NixOS 24.05, as it leads to more issues being opened erroneously.

A release of Input Leap will not be made until we, the maintainers, are happy with the state of things.
