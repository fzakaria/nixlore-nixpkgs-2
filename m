From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/plasma5: 5.24.3 -> 5.24.4
Date: Tue, 29 Mar 2022 23:56:39 +0000
Message-ID: <166266.c1082478471@nixpkgs.nixlore.dev>
In-Reply-To: <166266@nixpkgs.nixlore.dev>
References: <166266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166266#issuecomment-1082478471
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I was not aware of that commit. From what I can see, it only makes those packages (`qtdeclarative` and `qtx11extras`) not be required for `breeze-qt5` build, but I'd say it's still good if we leave them, as some compile-time functionality may still depend, since they're still looked for at configure time. Either way, the build is passing and I'm running on top of this right now, everything is working fine, as expected.
