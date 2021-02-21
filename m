From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3's mimetypes module is broken on NixOS
Date: Sun, 21 Feb 2021 13:54:40 +0000
Message-ID: <113901.c782861958@nixpkgs.nixlore.dev>
In-Reply-To: <113901@nixpkgs.nixlore.dev>
References: <113901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113901#issuecomment-782861958
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default mimetypes are loaded impurely https://github.com/python/cpython/blob/5c0c325453a175350e3c18ebb10cc10c37f9595c/Lib/mimetypes.py#L42. The `xdg.mime` module should maybe also create a `/etc/mime.types` file. I am not familiar with this as all. In any case, its a wider NixOS issue.
