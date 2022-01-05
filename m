From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebird_4.src: fix sha256
Date: Wed, 05 Jan 2022 10:09:01 +0000
Message-ID: <153556.c1005548043@nixpkgs.nixlore.dev>
In-Reply-To: <153556@nixpkgs.nixlore.dev>
References: <153556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153556#issuecomment-1005548043
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another upstream retag, change looks good to me (thanks to [export-subst](https://github.com/FirebirdSQL/firebird/blob/v4.0.0/extern/libtomcrypt/.gitattributes) again, see also #84312)... https://github.com/FirebirdSQL/firebird/compare/1b7df366724847ca92fa839e3a3d7816e2308751...141bb5491d24cb363f03c5a0786a32f73a1faa5b

@ofborg build firebird_4 wt3 wt4 wt flamerobin fileshelter
