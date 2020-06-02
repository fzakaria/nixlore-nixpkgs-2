From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra-unstable-2020-04-16 is broken on 20.03
Date: Tue, 02 Jun 2020 13:14:50 +0000
Message-ID: <89305.c637534524@nixpkgs.nixlore.dev>
In-Reply-To: <89305@nixpkgs.nixlore.dev>
References: <89305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89305#issuecomment-637534524
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had the time to actually test a migration on my personal Hydra with a bit of live data.
It worked fine, however I found a regression in `hydra-send-stats` which I'm going to fix now before considering this mergable.
