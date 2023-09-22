From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 4.8.4 -> 4.11.1
Date: Fri, 22 Sep 2023 21:11:51 +0000
Message-ID: <244598.c1732037625@nixpkgs.nixlore.dev>
In-Reply-To: <244598@nixpkgs.nixlore.dev>
References: <244598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244598#issuecomment-1732037625
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding that I tested pinning these glib versions to telegram, and it worked perfectly from this tags to the latest commit in each of the four involved repos. I just needed to prefix ${glib.out}/lib to LD_LIBRARY_PATH in telegram's wrapper.
