From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Alegreya
Date: Mon, 15 Jun 2020 13:38:54 +0000
Message-ID: <90245.c644141049@nixpkgs.nixlore.dev>
In-Reply-To: <90245@nixpkgs.nixlore.dev>
References: <90245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90245#issuecomment-644141049
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for packaging these amazing fonts, I didn't know them before :smile:

During review of my own fonts package #83537, it came up that `mkDerivation` should be used to create font derivations, instead of `fetchzip`.
Using `fetchzip` directly has the disadvantage that it makes it impossible to override these derivations with `<font>.overrideAttrs`. Also, it's odd to use `fetchzip` but override the builtin unpacking :)
