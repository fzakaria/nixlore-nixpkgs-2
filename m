From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pinnwand: init; steck: init at 0.5.0; nixos/tests/pinnwand: init
Date: Thu, 06 Aug 2020 11:11:22 +0000
Message-ID: <89444.c669864816@nixpkgs.nixlore.dev>
In-Reply-To: <89444@nixpkgs.nixlore.dev>
References: <89444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89444#issuecomment-669864816
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think its not working because `build-backend = "poetry.masonry.api"` is missing under `[build-system]`. but I have not tested it.
