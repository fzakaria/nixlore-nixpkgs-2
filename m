From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-10-13
Date: Mon, 17 Oct 2022 02:24:54 +0000
Message-ID: <195862.c1280186527@nixpkgs.nixlore.dev>
In-Reply-To: <195862@nixpkgs.nixlore.dev>
References: <195862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195862#issuecomment-1280186527
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cc-wrapper arg deduplication seems to have broken netcat-openbsd on x86_64-linux, bisected failure to 0bea4a194f7103fcedc0226a74e50657875a7c4d
