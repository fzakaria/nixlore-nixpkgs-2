From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uwsgi 2.0.21: python plugin doesn't work
Date: Wed, 28 Jun 2023 18:54:22 +0000
Message-ID: <240391.c1611918924@nixpkgs.nixlore.dev>
In-Reply-To: <240391@nixpkgs.nixlore.dev>
References: <240391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240391#issuecomment-1611918924
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `"python"` is missing from the [list of basePlugins](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/servers/uwsgi/default.nix#L88) in l.88 - if I add it there, it shows up in the plugin list:

![image](https://github.com/NixOS/nixpkgs/assets/11145016/9eff473d-4834-4477-b06b-11988758490b)
