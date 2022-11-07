From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add tzdata as dependency and set tzdir env var
Date: Mon, 07 Nov 2022 14:57:49 +0000
Message-ID: <199163.c1305736454@nixpkgs.nixlore.dev>
In-Reply-To: <199163@nixpkgs.nixlore.dev>
References: <199163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199163#issuecomment-1305736454
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is that, on my NixOS system, it does look up the zoneinfo from the system; without any env var wrapping.

I'm not advocating for wrapping emacs with the env var explicitly setting zoneinfo to somwhere, I'm advocating for not setting the env var at all.
