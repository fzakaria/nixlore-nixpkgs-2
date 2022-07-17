From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-obc: init at 1.3.0
Date: Sun, 17 Jul 2022 05:54:56 +0000
Message-ID: <180711.c1186412085@nixpkgs.nixlore.dev>
In-Reply-To: <180711@nixpkgs.nixlore.dev>
References: <180711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180711#issuecomment-1186412085
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we copying this into opt? Can't we copy this under $out/share or something more FHS?

I opted for `opt` because of the unconventional structure but `share` is fine to me too.
