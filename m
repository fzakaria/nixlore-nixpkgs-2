From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visidata on macOS fails from ftpfs.py test
Date: Sun, 18 Oct 2020 07:32:49 +0000
Message-ID: <100595.c711129243@nixpkgs.nixlore.dev>
In-Reply-To: <100595@nixpkgs.nixlore.dev>
References: <100595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100595#issuecomment-711129243
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would put the optionals in parentheses and you need a `++` afterwards. Not sure how the linked version ends up getting evaluated, might be something strange
