From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Cinnamon v4.8
Date: Sun, 07 Feb 2021 18:24:46 +0000
Message-ID: <112147.c774726832@nixpkgs.nixlore.dev>
In-Reply-To: <112147@nixpkgs.nixlore.dev>
References: <112147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112147#issuecomment-774726832
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the patch in `cinnamon-session` that you asked about, I think before it maybe **required** us to use elogind and not all the dbus-glib references were cleaned up. If I look at the buildsystem now https://github.com/linuxmint/cinnamon-session/search?q=elogind&type=code it's now optional and I **think** should work as intended.
