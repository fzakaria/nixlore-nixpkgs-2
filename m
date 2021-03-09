From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bgpalerter: init at 1.28.1
Date: Tue, 09 Mar 2021 23:54:25 +0000
Message-ID: <115474.c794624047@nixpkgs.nixlore.dev>
In-Reply-To: <115474@nixpkgs.nixlore.dev>
References: <115474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115474#issuecomment-794624047
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the dependencies into the shared node package set as suggested, and cleaned up the expression. The new generated node package set will affect other packages so I've added it in a separate commit.
