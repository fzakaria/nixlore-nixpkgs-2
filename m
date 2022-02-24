From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python38Packages.fastapi is broken
Date: Thu, 24 Feb 2022 15:02:02 +0000
Message-ID: <160333.c1049948934@nixpkgs.nixlore.dev>
In-Reply-To: <160333@nixpkgs.nixlore.dev>
References: <160333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160333#issuecomment-1049948934
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @ozkutuk mentioned, you have to use `pythonX.withPackages (ps: [ ps.fastapi ])`, not just `pythonXPackages.fastapi`
