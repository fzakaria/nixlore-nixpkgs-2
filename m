From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 06:44:43 +0000
Message-ID: <245243.c1676767107@nixpkgs.nixlore.dev>
In-Reply-To: <245243@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#issuecomment-1676767107
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work! Good to see this happening.

> * Various sections in the Nixpkgs manual for contributing to specific parts, like [this one](https://github.com/NixOS/nixpkgs/blob/58b1c722f70fff9e967f140f714f19022cc219d1/doc/languages-frameworks/python.section.md#contributing-contributing) for Python (which has taken the `#contributing` anchor..), or [this one](https://github.com/NixOS/nixpkgs/blob/58b1c722f70fff9e967f140f714f19022cc219d1/doc/languages-frameworks/r.section.md#updating-the-package-set-updating-the-package-set) for R

As an example, where would the Python-specific contributing part go to? `**/README.md`? And how is that to be discovered then by say somebody new that wants to contribute? I suggest having a section in `CONTRIBUTING.md`, like the Nixpkgs manual, that covers the larger/common languages/frameworks, essentially just linking to the corresponding `README.md`.

Maybe after that we could use a tool (e.g. sphinx or whatever we use now for the manual) to compile the various `README.md` into a contributing manual.
