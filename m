From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber: Failed to set scheduler settings
Date: Mon, 11 Apr 2022 13:58:01 +0000
Message-ID: <168276.c1095087365@nixpkgs.nixlore.dev>
In-Reply-To: <168276@nixpkgs.nixlore.dev>
References: <168276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168276#issuecomment-1095087365
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that looks like it's actually a different warning that originates from here: https://gitlab.gnome.org/GNOME/glib/-/blob/main/glib/gthread-posix.c#L1263

Either way this does not seem to be a problem, unless you're observing some other issue?
