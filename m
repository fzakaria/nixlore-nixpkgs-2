From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty crashes on start
Date: Mon, 30 Aug 2021 13:19:27 +0000
Message-ID: <136123.c908336831@nixpkgs.nixlore.dev>
In-Reply-To: <136123@nixpkgs.nixlore.dev>
References: <136123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136123#issuecomment-908336831
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you perhaps updated your graphics driver / opengl recently?
If so, have you tried rebooting it?
Seems like alacritty wasn't able to find usable OpenGL driver.

You might have to check if there's an update for your GPU driver, if you haven't.

p.s have you checked the issues on alacritty repo? There's few issues that might help you, search for `Error creating GL context`.
