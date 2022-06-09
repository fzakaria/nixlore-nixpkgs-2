From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonImportsCheck fails to detect missing runtime setuptools dependency
Date: Thu, 09 Jun 2022 20:25:04 +0000
Message-ID: <133032.c1151583429@nixpkgs.nixlore.dev>
In-Reply-To: <133032@nixpkgs.nixlore.dev>
References: <133032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133032#issuecomment-1151583429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we could work around this by moving the setuptools package to the one hook that needs it.
