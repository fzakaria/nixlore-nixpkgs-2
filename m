From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.skia-pathops: build failure on darwin (x86_64)
Date: Thu, 30 Jun 2022 15:27:55 +0000
Message-ID: <179200.c1171361591@nixpkgs.nixlore.dev>
In-Reply-To: <179200@nixpkgs.nixlore.dev>
References: <179200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179200#issuecomment-1171361591
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workaround was to add an override to my `pythonPackages` to set `doInstallCheck = false` on `fonttools`. But yes, fixing `skia-pathops` to work on darwin is 👍 .
