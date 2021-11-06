From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fscryptctl-experimental: remove the package
Date: Sat, 06 Nov 2021 16:51:03 +0000
Message-ID: <144885.c962478480@nixpkgs.nixlore.dev>
In-Reply-To: <144885@nixpkgs.nixlore.dev>
References: <144885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144885#issuecomment-962478480
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think an alias is the best idea in this case as it could create subtle breakage. Maybe something like `throw "The package fscryptctl-experimental was removed. Please switch to fscryptctl."`?
