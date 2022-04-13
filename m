From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser crashes on file dialog
Date: Wed, 13 Apr 2022 13:43:28 +0000
Message-ID: <168484.c1098068132@nixpkgs.nixlore.dev>
In-Reply-To: <168484@nixpkgs.nixlore.dev>
References: <168484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168484#issuecomment-1098068132
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused: qutebrowser has no GTK dependency at all, AFAIK. The file picker dialog opens up just fine and it's a standard Qt window, for me.

Maybe this has something to do with your theme `Adwaita::Style`, I have no Qt themes installed.
