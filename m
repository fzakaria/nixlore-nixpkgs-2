From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cq-editor aborts when started
Date: Tue, 28 Jul 2020 22:34:44 +0000
Message-ID: <93956.c665328642@nixpkgs.nixlore.dev>
In-Reply-To: <93956@nixpkgs.nixlore.dev>
References: <93956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93956#issuecomment-665328642
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you're right. Back when I wrote that the wrappers didn't work on Python scripts.

https://github.com/NixOS/nixpkgs/blob/f033c3470fcfccb4cad462fd555e1a2849373eb9/doc/languages-frameworks/qt.xml#L92

I'll update the nixpkgs expression to the `mkDerivationWith buildPythonPackage {` format soon, I think that's preferred over `wrapQtAppsHook`. 

It's still odd that the current nixpkgs works on one machine and not another. I should probably make a clean VM for testing this, I'll try to get that done later on today.
