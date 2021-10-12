From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybind11: 2.7.1 -> 2.8.0
Date: Tue, 12 Oct 2021 19:23:26 +0000
Message-ID: <140831.c941340229@nixpkgs.nixlore.dev>
In-Reply-To: <140831@nixpkgs.nixlore.dev>
References: <140831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140831#issuecomment-941340229
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinning pikepdf to pybind11 v2.7.x fixes downstream ocrmypdf. Would that be acceptable? It would be nice to not prevent the rest of nixpkgs from proceeding to v2.8.0 due to this issue.
