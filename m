From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: sysconfdir is "$out/etc" on Darwin, but "/etc" on all other platforms
Date: Thu, 20 Apr 2023 13:11:16 +0000
Message-ID: <93784.c1516303436@nixpkgs.nixlore.dev>
In-Reply-To: <93784@nixpkgs.nixlore.dev>
References: <93784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93784#issuecomment-1516303436
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the most common case (github access), the keychain helper would only really help with https credentials anyways (which are deprecated on github).

I *think* it also helps a great deal with SSH access (as the keychain holds SSH passphrases and helps with automatic SSH key access, so I never have to type these in on MacOS).
