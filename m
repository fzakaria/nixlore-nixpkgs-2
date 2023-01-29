From: "DorZion" <DorZion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver: 22.2.2 -> 22.3.3
Date: Sun, 29 Jan 2023 09:49:14 +0000
Message-ID: <213199.c1407615041@nixpkgs.nixlore.dev>
In-Reply-To: <213199@nixpkgs.nixlore.dev>
References: <213199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213199#issuecomment-1407615041
X-GitHub-Login: DorZion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I have no idea what to do in this case.

That's a long shot but the only thing I can think of is the maven override in the expression. It's not really overridden anymore in `all-packages.nix`, maybe that causes that weird behavior?
