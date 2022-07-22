From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: init at 1.0.5
Date: Fri, 22 Jul 2022 13:07:59 +0000
Message-ID: <182358.c1192555572@nixpkgs.nixlore.dev>
In-Reply-To: <182358@nixpkgs.nixlore.dev>
References: <182358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182358#issuecomment-1192555572
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we enable it at compile time?

Looks like it just creates an additional binary called `kanata_cmd_enabled`. I see nothing wrong with just adding the flag by default. 

You can also add an additional boolean as an input, something like `{ cmd ? false }`, and modify compilation flags depending on its value. That way a user can easily override the package if that functionality is needed.
