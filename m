From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing cursor theme in GNOME
Date: Mon, 04 Oct 2021 18:52:25 +0000
Message-ID: <140505.c933760713@nixpkgs.nixlore.dev>
In-Reply-To: <140505@nixpkgs.nixlore.dev>
References: <140505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140505#issuecomment-933760713
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd only used KDE until very recently so I can't compare it to older nixpkgs revs. Could there be impurities from KDE that are causing this? I tried to make doubly sure I didn't have any options left from it.
The cursor theme is still missing with `wayland = false`, but the white square doesn't appear.
Here's an image that should illustrate that the Adwaita theme (which to my understanding is the intended default) is not being applied. This is what shows when hovering over a link.

https://user-images.githubusercontent.com/9434715/135907374-02d7d1bd-ebf9-4468-9f1c-b4624b1d23a5.png
