From: "cmr-a" <cmr-a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Short-timed periodic freezes in Firefox
Date: Mon, 19 Apr 2021 00:02:07 +0000
Message-ID: <106018.c822089993@nixpkgs.nixlore.dev>
In-Reply-To: <106018@nixpkgs.nixlore.dev>
References: <106018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106018#issuecomment-822089993
X-GitHub-Login: cmr-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the same problem as #94502. I left a comment on that issue with some workarounds.

Anyone having this problem should check if they are missing entries in ~/.config/mimeapps.list for "x-scheme-handler/http".

In my testing I opened Gnome Settings -> Default Applications and used this to change my default web browser to something other than Firefox, then to change it back to Firefox. After this ~/.config/mimeapps.list contained the correct entries. If you instead click the "Make Default" button in Firefox then I don't think this will happen.
