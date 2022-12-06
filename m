From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: Use prebuilt z3
Date: Tue, 06 Dec 2022 17:21:45 +0000
Message-ID: <204330.c1339717575@nixpkgs.nixlore.dev>
In-Reply-To: <204330@nixpkgs.nixlore.dev>
References: <204330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204330#issuecomment-1339717575
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this is because it tries to `cd` into the source root before `postUnpack`? I changed that based on @SuperSandro2000 review during the Isabelle2022 update
