From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cemu: 2.0-36 -> 2.0-39
Date: Fri, 19 May 2023 11:43:41 +0000
Message-ID: <231786.c1554449704@nixpkgs.nixlore.dev>
In-Reply-To: <231786@nixpkgs.nixlore.dev>
References: <231786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231786#issuecomment-1554449704
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now tries dlopen libgamemode at runtime, shall we patch that to absolute path: https://github.com/cemu-project/Cemu/blob/eda4cf4b241d56c5c16f6aa4d135b8a269676a76/dependencies/gamemode/lib/gamemode_client.h#L190
