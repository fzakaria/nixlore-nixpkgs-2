From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyd: 2.4.2 -> 2.4.3
Date: Wed, 26 Jul 2023 09:26:37 +0000
Message-ID: <245327.c1651347850@nixpkgs.nixlore.dev>
In-Reply-To: <245327@nixpkgs.nixlore.dev>
References: <245327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245327#issuecomment-1651347850
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works now. The program calls `nice` which was blocked by systemd.
cc module author @woojiq
