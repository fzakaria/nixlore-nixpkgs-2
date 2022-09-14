From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: install cmake config at expected config path
Date: Wed, 14 Sep 2022 00:31:17 +0000
Message-ID: <191120.c1246086784@nixpkgs.nixlore.dev>
In-Reply-To: <191120@nixpkgs.nixlore.dev>
References: <191120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191120#issuecomment-1246086784
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably doing a `c-ares.overrideAttrs(o: { nativeBuildInputs = (o.nativeBuildInputs or []) ++ [ cmake ])` might be best, then you get all of the cmake configuration
