From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "/dev/fd/62: No such file or directory" in init script on nixos-unstable(-small)
Date: Wed, 09 Sep 2020 00:01:35 +0000
Message-ID: <97383.c689199859@nixpkgs.nixlore.dev>
In-Reply-To: <97383@nixpkgs.nixlore.dev>
References: <97383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97383#issuecomment-689199859
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why I think we should block on this: there should be no scary pointless outputs in the init script in nixos. Same if the activation script was being loud and scary for no reason.
