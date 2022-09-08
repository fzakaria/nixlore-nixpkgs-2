From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmfakecloud: build the web ui
Date: Thu, 08 Sep 2022 01:10:09 +0000
Message-ID: <189639.c1240096157@nixpkgs.nixlore.dev>
In-Reply-To: <189639@nixpkgs.nixlore.dev>
References: <189639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189639#issuecomment-1240096157
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making the changes.

One last thing: could you make the packages for the server and the web
UI share the same source? (To avoid any chance of version mismatch when
updating the package in the future).
