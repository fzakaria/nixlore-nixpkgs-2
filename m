From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils: only set packpath/rtp as needed
Date: Sun, 19 Mar 2023 05:05:14 +0000
Message-ID: <221852.c1475106190@nixpkgs.nixlore.dev>
In-Reply-To: <221852@nixpkgs.nixlore.dev>
References: <221852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221852#issuecomment-1475106190
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you are just annoyed to see a useless folder in packpath ?

This.

IIUC, your PR makes it optional. But I thought it shouldn't be added to the startupCommands at all if the directory is empty.
