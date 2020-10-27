From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxdomain: init at 1.0.1
Date: Tue, 27 Oct 2020 00:11:15 +0000
Message-ID: <101669.c716894600@nixpkgs.nixlore.dev>
In-Reply-To: <101669@nixpkgs.nixlore.dev>
References: <101669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101669#issuecomment-716894600
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 This is a module with a `__main__` so you can do `python -m foo`. Do you want me to create a small bin/ bash wrapper that does `<python> -m nxdomain "$@"`?
