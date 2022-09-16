From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure of img2pdf as a dependency of pdfarranger
Date: Fri, 16 Sep 2022 15:47:50 +0000
Message-ID: <191359.c1249524183@nixpkgs.nixlore.dev>
In-Reply-To: <191359@nixpkgs.nixlore.dev>
References: <191359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191359#issuecomment-1249524183
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be fixed on master.

```
$ nix-build https://github.com/NixOS/nixpkgs/archive/master.tar.gz -A python3Packages.img2pdf
/nix/store/9ad186p8n1zhrdvbxx10rajs71hls8h3-python3.10-img2pdf-0.4.4
```
