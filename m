From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fluffychat updates & jsoncpp bump
Date: Wed, 12 Apr 2023 11:54:28 +0000
Message-ID: <223117.c1505138728@nixpkgs.nixlore.dev>
In-Reply-To: <223117@nixpkgs.nixlore.dev>
References: <223117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223117#issuecomment-1505138728
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because you used `name = "fluffychat"` instead of `pname = "fluffychat"`.
