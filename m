From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libclc: fix .pc paths
Date: Sun, 11 Jun 2023 23:29:33 +0000
Message-ID: <235823.c1586377221@nixpkgs.nixlore.dev>
In-Reply-To: <235823@nixpkgs.nixlore.dev>
References: <235823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235823#issuecomment-1586377221
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, good catch. Needed to remove the cmake include dir override. Should be working properly now.
