From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grapejuice can be broken by new wine versions
Date: Thu, 09 Mar 2023 19:17:04 +0000
Message-ID: <220062.c1462636813@nixpkgs.nixlore.dev>
In-Reply-To: <220062@nixpkgs.nixlore.dev>
References: <220062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220062#issuecomment-1462636813
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the substitution, I'm not sure why it wouldn't update for newer wine builds? Seems kinda weird..

seems grapejuice copies the file to $HOME on first setup so the path won't be changed on wine hash changes
