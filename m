From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: 2.13.3 -> 2.15.1
Date: Mon, 22 May 2023 18:13:44 +0000
Message-ID: <233439.c1557680525@nixpkgs.nixlore.dev>
In-Reply-To: <233439@nixpkgs.nixlore.dev>
References: <233439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233439#issuecomment-1557680525
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But what happens if someone uses this optional Nix feature? Will it fail in some unknown ways? What are the expectations of our users in that regards?

There's an explicit warning in the docs saying that it might break whatever. So people shouldn't enable it by accident without knowing what they are doing
