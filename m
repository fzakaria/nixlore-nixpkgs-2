From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311: 3.11.0a7 -> 3.11.0b3
Date: Tue, 14 Jun 2022 15:27:16 +0000
Message-ID: <173998.c1155352980@nixpkgs.nixlore.dev>
In-Reply-To: <173998@nixpkgs.nixlore.dev>
References: <173998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173998#issuecomment-1155352980
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt the issue has much to do with the SDK version requirements. Those calls are quite ancient and are available in the current SDK (e.g., `openpty` in `/nix/store/46qj01lcjz48wb4hc7mvn3mhb3syda7h-Libsystem-osx-10.11.6/include/util.h`).
