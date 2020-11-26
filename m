From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Thu, 26 Nov 2020 13:18:39 +0000
Message-ID: <104908.c734293834@nixpkgs.nixlore.dev>
In-Reply-To: <104908@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#issuecomment-734293834
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You cannot set `makeWrapperArgs` in Nix directly, it will get mangled when serialized for bash.

What do you mean the prefix does not work? Is it not appearing in the created wrapper?
