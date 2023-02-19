From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchTorrent: init
Date: Sun, 19 Feb 2023 14:41:22 +0000
Message-ID: <217151.c1436006777@nixpkgs.nixlore.dev>
In-Reply-To: <217151@nixpkgs.nixlore.dev>
References: <217151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217151#issuecomment-1436006777
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like there to be multiple backends in `fetchFromBittorrent` selectable like `fetchFromBittorrent { backend = "aria2"; }` that way people can select what they'd rather be using.
