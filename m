From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: breaks downstream derivations which edit wrappers
Date: Wed, 11 May 2022 19:07:47 +0000
Message-ID: <172592.c1124189290@nixpkgs.nixlore.dev>
In-Reply-To: <172592@nixpkgs.nixlore.dev>
References: <172592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172592#issuecomment-1124189290
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with this particular derivation was fixed in https://github.com/NixOS/nixpkgs/pull/164163 by reverting makeBinaryWrapper, but it looks like in future binary wrappers will be back and it will break again (#172583 plans a fix for variable expansion).
