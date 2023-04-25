From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails due to wg-quick
Date: Tue, 25 Apr 2023 09:54:44 +0000
Message-ID: <228055.c1521507303@nixpkgs.nixlore.dev>
In-Reply-To: <228055@nixpkgs.nixlore.dev>
References: <228055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228055#issuecomment-1521507303
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, the service's ExecStop calls `wg-quick down`, which should remove the interface. Can you confirm that it runs when you rebuild?
