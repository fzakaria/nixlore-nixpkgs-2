From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cchardet: fix build on non-x86_64
Date: Mon, 07 Feb 2022 08:20:55 +0000
Message-ID: <158349.c1031189394@nixpkgs.nixlore.dev>
In-Reply-To: <158349@nixpkgs.nixlore.dev>
References: <158349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158349#issuecomment-1031189394
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Suggest you report this upstream too.

@risicle
Not sure whether this is a true bug or whether this is caused by running the i686 build on x86_64. 
This needs ore investigation before a proper issue can be opened upstream (the issue might even be in upstream's upstream `uchardet`).
