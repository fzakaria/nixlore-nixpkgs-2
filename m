From: "willemml" <willemml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add aarch64-darwin and x86_64-darwin to platforms
Date: Thu, 05 Jan 2023 18:54:22 +0000
Message-ID: <209197.c1372607497@nixpkgs.nixlore.dev>
In-Reply-To: <209197@nixpkgs.nixlore.dev>
References: <209197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209197#issuecomment-1372607497
X-GitHub-Login: willemml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure, I thought that creating a separate package for the same software was a bit overkill. But I could create a new package if necessary. I did briefly attempt to get compilation working on mac.

Allowing for compilation instead of binary download on mac would require adding darwin support for the qt libs and librasterbar-torrent if I remember correctly.
