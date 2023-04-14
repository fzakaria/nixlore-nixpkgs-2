From: "bayazidbh" <bayazidbh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: freedownloadmanager
Date: Fri, 14 Apr 2023 11:33:08 +0000
Message-ID: <225020.c1508369668@nixpkgs.nixlore.dev>
In-Reply-To: <225020@nixpkgs.nixlore.dev>
References: <225020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225020#issuecomment-1508369668
X-GitHub-Login: bayazidbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's neat. I'm still new to Nix, so I'm not sure about the policy but I think exec should also have `QT_QPA_PLATFORM=xcb` just in case user is on wayland since I recently tested it on Nobara and the window won't show up unless you specify that env var.
