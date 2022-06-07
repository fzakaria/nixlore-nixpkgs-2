From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome settings should have a schema_version
Date: Tue, 07 Jun 2022 10:37:47 +0000
Message-ID: <173938.c1148494449@nixpkgs.nixlore.dev>
In-Reply-To: <173938@nixpkgs.nixlore.dev>
References: <173938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173938#issuecomment-1148494449
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pardon my ignorance but what is the problem with just setting the schema to the corresponding package version? Add `passthru.schema_version = latest supported by this version of the software;` and then `services.adguardhome.settings.schema_version = cfg.package.schema_version or 0;`, etc...?
