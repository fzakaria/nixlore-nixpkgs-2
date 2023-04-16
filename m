From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chirp: Crash on opening or saving files
Date: Sun, 16 Apr 2023 21:32:00 +0000
Message-ID: <226524.c1510493661@nixpkgs.nixlore.dev>
In-Reply-To: <226524@nixpkgs.nixlore.dev>
References: <226524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226524#issuecomment-1510493661
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the issue on both GNOME 44 and Xfce 4.18, so I'm not sure what the solution is. But maybe adding both `gsettings-desktop-schemas` and `glib` to `buildInputs` would help?
