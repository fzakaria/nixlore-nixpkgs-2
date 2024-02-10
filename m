From: "talw" <talw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-mozc will run not
Date: Sat, 10 Feb 2024 12:53:28 +0000
Message-ID: <165894.c1937000513@nixpkgs.nixlore.dev>
In-Reply-To: <165894@nixpkgs.nixlore.dev>
References: <165894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165894#issuecomment-1937000513
X-GitHub-Login: talw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zoglesby I made a patch #166914. Could you try it?

I have a feeling this will not work for you now due to https://github.com/NixOS/nixpkgs/pull/282148

Apparently `mozc_emacs_helper` just changed paths (it's in `/bin` now under the ibus-mozc store path).

So I think it should continue to work as long as the emacs variable `mozc-helper-program-name` is updated.

(I'm using fcitx5 so it didn't hit me, but I came across this by chance and thought I should let you know)
