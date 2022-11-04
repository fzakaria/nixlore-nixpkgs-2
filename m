From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Fri, 04 Nov 2022 12:01:21 +0000
Message-ID: <198805.c1303340287@nixpkgs.nixlore.dev>
In-Reply-To: <198805@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#issuecomment-1303340287
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does that matter? I can't build with `enableS3 = false; enableGcs = false;`. But it looks like we only have to add it when `enableFlight` is on.
