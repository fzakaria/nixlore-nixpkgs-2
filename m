From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: Add a "USE flag" for Wayland support
Date: Sun, 24 Jan 2021 14:17:36 +0000
Message-ID: <110693.c766355465@nixpkgs.nixlore.dev>
In-Reply-To: <110693@nixpkgs.nixlore.dev>
References: <110693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110693#issuecomment-766355465
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I forgot to consider that :o Tanks!

After thinking a bit more about this I believe it's actually for the best to keep the Wayland support disabled by default (upstream enables the Wayland support by default but the only use seems to be for the "Interactive debugger for XKB keymaps for Wayland" which I assume only very few people will ever need).
