From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r2mod_cli: init at 1.0.5
Date: Fri, 11 Dec 2020 05:54:42 +0000
Message-ID: <105391.c742987922@nixpkgs.nixlore.dev>
In-Reply-To: <105391@nixpkgs.nixlore.dev>
References: <105391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105391#issuecomment-742987922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's wrong with just overwriting phases?

Some hooks expect phases to contain certain code and overwriting them breaks the hooks.
