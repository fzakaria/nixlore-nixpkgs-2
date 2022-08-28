From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcap: update mime types
Date: Sun, 28 Aug 2022 22:18:03 +0000
Message-ID: <188537.c1229565626@nixpkgs.nixlore.dev>
In-Reply-To: <188537@nixpkgs.nixlore.dev>
References: <188537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188537#issuecomment-1229565626
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure if we should do this or not.

don't think we should. `application/manifest+json` is an official type but not being included in the package should be raised with upstream instead, and `text/x-component` is a long-obsolete IE specific type for DHTML.
