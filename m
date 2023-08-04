From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemd stage 1 assert initrd commands are empty
Date: Fri, 04 Aug 2023 09:45:03 +0000
Message-ID: <227633.c1665333515@nixpkgs.nixlore.dev>
In-Reply-To: <227633@nixpkgs.nixlore.dev>
References: <227633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227633#issuecomment-1665333515
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, looks like all of them also set `boot.initrd.services.udev.packages`.
