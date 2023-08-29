From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mariadb: 11.0.3, 10.11.5, 10.10.6, 10.9.8, 10.6.15, 10.5.22 & 10.4.31
Date: Tue, 29 Aug 2023 08:57:29 +0000
Message-ID: <249319.c1697039471@nixpkgs.nixlore.dev>
In-Reply-To: <249319@nixpkgs.nixlore.dev>
References: <249319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249319#issuecomment-1697039471
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

automysqlbackup test failing is not a regression.  IIRC it's been so for a long time.  Perhaps we'd better remove it from `.meta.tests`, as it's confusing (e.g. in OfBorg CI).
