From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: 2.4.3 -> 2.4.5
Date: Sat, 10 Jun 2023 09:19:20 +0000
Message-ID: <236626.c1585580503@nixpkgs.nixlore.dev>
In-Reply-To: <236626@nixpkgs.nixlore.dev>
References: <236626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236626#issuecomment-1585580503
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this fixes a crash in Firefox.

I'm not sure about backporting to 23.05. According to the [upstream issue](https://github.com/OpenPrinting/cups/issues/719), the problem appears only in version 2.4.3 which is not in 23.05 (the backport label was removed in #235373).
