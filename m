From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver doesn't support multiple GPU setups
Date: Thu, 31 Dec 2020 14:53:09 +0000
Message-ID: <108018.c752980192@nixpkgs.nixlore.dev>
In-Reply-To: <108018@nixpkgs.nixlore.dev>
References: <108018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108018#issuecomment-752980192
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is similar with issue https://github.com/NixOS/nixpkgs/issues/75007 (lack of flexibility in multi-devices configuration using `libinput`).

I think a refactoring of the Xserver related modules is really needed, those limitations are kinda bad and surprising for the users.
