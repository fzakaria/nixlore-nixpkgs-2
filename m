From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual studio code (vscode) only show a blank window after a recent update
Date: Mon, 09 Oct 2023 13:25:49 +0000
Message-ID: <259929.c1753011644@nixpkgs.nixlore.dev>
In-Reply-To: <259929@nixpkgs.nixlore.dev>
References: <259929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259929#issuecomment-1753011644
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, removing the GPUCache does fix this issue, at least for the moment.
Thanks.
> Removing `~/.config/Code/GPUCache/` fixed the issue for me (and for now, supposedly the issue might return) even without the workaround electron flag.
