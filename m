From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't startup epiphany: can't bind mount
Date: Thu, 06 May 2021 06:44:29 +0000
Message-ID: <121603.c833271062@nixpkgs.nixlore.dev>
In-Reply-To: <121603@nixpkgs.nixlore.dev>
References: <121603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121603#issuecomment-833271062
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this only shows that `bwrap` emits the error message. To trace what it actually does, could you try adding the `-f` flag?
