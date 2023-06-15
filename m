From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: add dependency for xdg-open
Date: Thu, 15 Jun 2023 21:28:47 +0000
Message-ID: <237994.c1593747205@nixpkgs.nixlore.dev>
In-Reply-To: <237994@nixpkgs.nixlore.dev>
References: <237994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237994#issuecomment-1593747205
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some desktop environments have problems with store paths in desktop files because they copy them (for example when you create a launcher or an shortcut on the desktop), and when the gc invalidates the store path the desktop file breaks.
