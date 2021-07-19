From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkcut does not start CUPS print jobs
Date: Mon, 19 Jul 2021 23:07:50 +0000
Message-ID: <130351.c882918924@nixpkgs.nixlore.dev>
In-Reply-To: <130351@nixpkgs.nixlore.dev>
References: <130351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130351#issuecomment-882918924
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that should be it. I always assumed `patchShebangs` was ran automatically in most cases to fix the issue of hardcoded `/usr/bin` references, Is this not the case here?
