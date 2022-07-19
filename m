From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noti: fix build
Date: Tue, 19 Jul 2022 13:23:17 +0000
Message-ID: <181892.c1189048850@nixpkgs.nixlore.dev>
In-Reply-To: <181892@nixpkgs.nixlore.dev>
References: <181892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181892#issuecomment-1189048850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package also requires a ``golang.org/x/sys`` bump rather than a pin of golang. Reverting and properly fix this, too.
