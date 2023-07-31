From: "h-tko" <h-tko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Mon, 31 Jul 2023 07:18:09 +0000
Message-ID: <240509.c1657804944@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1657804944
X-GitHub-Login: h-tko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It worked fine by doing the following:

---

CASA
ㄴ repo
　　  ㄴ config.yaml

pwd:
/Users/myuser/scan/repo

command I am running:
docker run -v /Users/myuser/scan/repo:/working-dir ghcr.io/fluidattacks/makes/arm64 m gitlab:fluidattacks/universe@trunk /skims scan config.yaml
