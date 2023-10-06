From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quarto: added platforms.all
Date: Fri, 06 Oct 2023 20:21:40 +0000
Message-ID: <259443.c1751361764@nixpkgs.nixlore.dev>
In-Reply-To: <259443@nixpkgs.nixlore.dev>
References: <259443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259443#issuecomment-1751361764
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the nested `with` statements are discouraged. in the meta section, the `with lib;` can be removed, and  the later `with`-s can be extended, like `with lib.maintainers`, etc
