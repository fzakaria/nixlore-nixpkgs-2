From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] blugon: fix build on darwin
Date: Sat, 24 Oct 2020 18:25:31 +0000
Message-ID: <101523.c716035304@nixpkgs.nixlore.dev>
In-Reply-To: <101523@nixpkgs.nixlore.dev>
References: <101523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101523#issuecomment-716035304
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's fair, I guess I was thinking it could work for anyone running sessions in XQuartz, but I don't know how common that workflow is in practice. Disabling darwin seems fine especially if it's not an intended platform, so maybe I should close this and backport platforms.linux + platforms.bsd?
