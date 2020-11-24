From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Migrate py37 programs to py3
Date: Tue, 24 Nov 2020 20:05:56 +0000
Message-ID: <103742.c733204611@nixpkgs.nixlore.dev>
In-Reply-To: <103742@nixpkgs.nixlore.dev>
References: <103742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103742#issuecomment-733204611
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer Do you know why there is a special python-package set ?

because the azure-cli lags 1-6 weeks behind most of the python azure sdk, or sometimes uses pre-releases for certain packages. azure-cli would essentially be unusable without it.
