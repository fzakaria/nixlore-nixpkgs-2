From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/invidious: use system user
Date: Thu, 03 Feb 2022 18:33:42 +0000
Message-ID: <157376.c1029282797@nixpkgs.nixlore.dev>
In-Reply-To: <157376@nixpkgs.nixlore.dev>
References: <157376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157376#issuecomment-1029282797
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no longer needed, since nscd is started automatically now, which fixes local database access for invidious not working with a dynamic user.
