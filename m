From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyproj: 3.4.1 -> 3.5.0
Date: Thu, 30 Mar 2023 06:06:36 +0000
Message-ID: <223627.c1489748079@nixpkgs.nixlore.dev>
In-Reply-To: <223627@nixpkgs.nixlore.dev>
References: <223627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223627#issuecomment-1489748079
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about adding `pythonImportsCheck` ?
```
  pythonImportsCheck = [ "pyproj" ];
```
