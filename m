From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn-mono: init at 1.37.17
Date: Fri, 17 Jun 2022 21:17:18 +0000
Message-ID: <177962.c1159232197@nixpkgs.nixlore.dev>
In-Reply-To: <177962@nixpkgs.nixlore.dev>
References: <177962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177962#issuecomment-1159232197
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I can't access my dev machine to confirm right now, but I suspect you might need mono in your PATH for it to work?

I would try in the root of your unity project: `nix shell -p omnisharp-roslyn mono6 --run omnisharp`.  It should load all the projects without errors.
