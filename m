From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerline-fonts: use mkDerivation
Date: Tue, 04 Oct 2022 13:44:33 +0000
Message-ID: <193935.c1267024945@nixpkgs.nixlore.dev>
In-Reply-To: <193935@nixpkgs.nixlore.dev>
References: <193935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193935#issuecomment-1267024945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need to create an extra derivation for just copying files and the output hash is also not required here.
