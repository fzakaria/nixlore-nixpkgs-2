From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undocumented: Mailspring requires `gnome-keyring.enable = true;`
Date: Sat, 27 Mar 2021 23:50:34 +0000
Message-ID: <102637.c808819040@nixpkgs.nixlore.dev>
In-Reply-To: <102637@nixpkgs.nixlore.dev>
References: <102637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102637#issuecomment-808819040
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this same issue and the solution was to enable a keyring service like `services.gnome3.gnome-keyring.enable = true;` **and** restart my computer. Where would be the appropriate place to write some docs that inform users they need a keyring service enabled for Mailspring to work?
