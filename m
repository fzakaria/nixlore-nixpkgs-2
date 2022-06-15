From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: build with vendored xxhash for now
Date: Wed, 15 Jun 2022 13:58:06 +0000
Message-ID: <177750.c1156510469@nixpkgs.nixlore.dev>
In-Reply-To: <177750@nixpkgs.nixlore.dev>
References: <177750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177750#issuecomment-1156510469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> staging-next is otherwise good to go, maybe we should merge this and have the proper fix go into the next cycle?

Everything that depends on that cmakefile will be broken. That does not sound like good to go.

> maybe we should merge this and have the proper fix go into the next cycle?

Or better we fix it right away so that we don't have the possibility to forget that we wanted to remove the workaround.
