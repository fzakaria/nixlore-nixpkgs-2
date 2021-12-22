From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Wed, 22 Dec 2021 20:04:25 +0000
Message-ID: <124378.c999831776@nixpkgs.nixlore.dev>
In-Reply-To: <124378@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#issuecomment-999831776
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has there been any movement on this? I would be happy to try and fix things up as needed.

Sorry everyone, I no longer have time to work on this, and I don't run cockroach at work anymore. Feel free to take over.

If you want to add the capability of building the commercial licensed versions, the changes I had in my package were adding `perl yacc` to deps and removing the `oss` suffix in build scripts.
