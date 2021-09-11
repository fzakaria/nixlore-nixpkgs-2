From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make NetworkManager plugins optional
Date: Sat, 11 Sep 2021 03:55:42 +0000
Message-ID: <137338.c917333633@nixpkgs.nixlore.dev>
In-Reply-To: <137338@nixpkgs.nixlore.dev>
References: <137338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137338#issuecomment-917333633
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just came up with another issue with the current plugin implementation: there is no module-level way to override the packages of these plugins. Thus, the only way to achieve this is a global system overlay. However, this will cause a rebuild of all reverse-dependencies, which may not be desired.
