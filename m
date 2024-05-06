From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium uses Widevine despite having BSD-3 license
Date: Mon, 06 May 2024 18:52:37 +0000
Message-ID: <115275.c2096694901@nixpkgs.nixlore.dev>
In-Reply-To: <115275@nixpkgs.nixlore.dev>
References: <115275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115275#issuecomment-2096694901
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, thanks, I managed to reproduce it now.

Might have been a fluke or specific to my use of `nix-shell` back when looked into this before.

---

I want to clarify that this is *not* violation of the BSD-3 license `chromium` uses.

I do however understand that some prefer having `chromium` not download additional unfree blobs.
