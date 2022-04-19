From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goku: 0.3.6 -> 0.3.11
Date: Tue, 19 Apr 2022 10:31:09 +0000
Message-ID: <122240.c1102482277@nixpkgs.nixlore.dev>
In-Reply-To: <122240@nixpkgs.nixlore.dev>
References: <122240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122240#issuecomment-1102482277
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is broken because of broken watchexec. Older versions work, the newer ones aren't compiling on aarch64-darwin. So this change is blocked by watchexec.
