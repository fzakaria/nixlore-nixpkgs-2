From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: 1.2.2 -> 1.2.3
Date: Wed, 03 Jan 2024 02:53:05 +0000
Message-ID: <259776.c1874790091@nixpkgs.nixlore.dev>
In-Reply-To: <259776@nixpkgs.nixlore.dev>
References: <259776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259776#issuecomment-1874790091
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work on gnome 45.2 with wayland and neither does the previous version, saying "failed to create capturer". 
The flatpak works so I think it's some dependency issue, or the sciter build is broken. [They're using flutter in their ci for the flatpak now](https://github.com/rustdesk/rustdesk/blob/master/flatpak/rustdesk.json).
