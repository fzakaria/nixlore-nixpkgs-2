From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-5: mark as deprecated
Date: Mon, 30 May 2022 01:48:40 +0000
Message-ID: <175354.c1140597250@nixpkgs.nixlore.dev>
In-Reply-To: <175354@nixpkgs.nixlore.dev>
References: <175354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175354#issuecomment-1140597250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, it looks like ofborg is failing because of the `lib.warn`. Does anyone have a suggestion as to how to do this instead?

Gate them behind config.aliases. Nevertheless they can't be used in tree anymore.
