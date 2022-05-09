From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission-gtk: fixup build on darwin
Date: Mon, 09 May 2022 12:23:01 +0000
Message-ID: <172138.c1121030202@nixpkgs.nixlore.dev>
In-Reply-To: <172138@nixpkgs.nixlore.dev>
References: <172138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172138#issuecomment-1121030202
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, so missing icons is an independent issue that I can reproduce on Linux by `env XDG_DATA_DIRS= transmission-gtk`
