From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.10.1 -> 1.12.1
Date: Thu, 20 Jan 2022 18:15:11 +0000
Message-ID: <155901.c1017785145@nixpkgs.nixlore.dev>
In-Reply-To: <155901@nixpkgs.nixlore.dev>
References: <155901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155901#issuecomment-1017785145
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the failing test, it probably needs realtime kit enabled and patching some file for `/usr/bin/env python3`.
