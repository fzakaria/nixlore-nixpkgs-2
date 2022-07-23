From: "jtremesay" <jtremesay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error when setting console keymap to fr-bepo
Date: Sat, 23 Jul 2022 21:07:31 +0000
Message-ID: <182631.c1193188691@nixpkgs.nixlore.dev>
In-Reply-To: <182631@nixpkgs.nixlore.dev>
References: <182631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182631#issuecomment-1193188691
X-GitHub-Login: jtremesay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fr-bepo-latin9` is `fr-bepo` minus the characters not available with the latin9 (iso-8859-15) encoding. Since I don't need them in tty, it's a better workaround.
