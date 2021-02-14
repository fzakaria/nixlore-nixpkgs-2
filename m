From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaper: 6.21 -> 6.23
Date: Sun, 14 Feb 2021 16:05:43 +0000
Message-ID: <112064.c778798647@nixpkgs.nixlore.dev>
In-Reply-To: <112064@nixpkgs.nixlore.dev>
References: <112064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112064#issuecomment-778798647
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `config` argument that was marked as unused by the automatic review is in fact used by the following line:
https://github.com/NixOS/nixpkgs/blob/9291151ded0be43c8dea883a361485adf80800a8/pkgs/applications/audio/reaper/default.nix#L13
