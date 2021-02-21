From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3's mimetypes module is broken on NixOS
Date: Sun, 21 Feb 2021 13:55:36 +0000
Message-ID: <113901.c782862102@nixpkgs.nixlore.dev>
In-Reply-To: <113901@nixpkgs.nixlore.dev>
References: <113901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113901#issuecomment-782862102
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the packaging, a package should not depend on system wide configuration. Maybe it is possible to create a file during the build that the build can use.
