From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice-fresh: 7.0.4.2 -> 7.1.0.3 & libreoffice-still: 6.3.5.2 -> 7.0.4.2
Date: Thu, 04 Feb 2021 13:54:52 +0000
Message-ID: <111887.c773318621@nixpkgs.nixlore.dev>
In-Reply-To: <111887@nixpkgs.nixlore.dev>
References: <111887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111887#issuecomment-773318621
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For postgresql I removed "--disable-postgresql-sdbc" from pkgs/applications/office/libreoffice/default.nix and added postgresql as buildInput
