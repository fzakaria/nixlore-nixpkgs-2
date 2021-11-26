From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pylama: 7.7.1 -> 8.0.6
Date: Fri, 26 Nov 2021 23:52:49 +0000
Message-ID: <147524.c980470099@nixpkgs.nixlore.dev>
In-Reply-To: <147524@nixpkgs.nixlore.dev>
References: <147524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147524#issuecomment-980470099
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the pylint dependency from trio because that makes cryptography depend on it and is probably the only reason this causes so many rebuilds.
