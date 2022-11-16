From: "gekoke" <gekoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pywalfox: init at 2.7.4
Date: Wed, 16 Nov 2022 10:06:00 +0000
Message-ID: <199805.c1316731705@nixpkgs.nixlore.dev>
In-Reply-To: <199805@nixpkgs.nixlore.dev>
References: <199805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199805#issuecomment-1316731705
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this too, but ended up ignoring it since the script was executable. I will patch out the call.

Now that you mention it, it would be nice to declaratively ensure the post-installation state too. Though I'm not sure if this should be something the Python package derivation should handle - probably more suited for a `service.foo.enable = true;` in home-manager. I might look into that later.
