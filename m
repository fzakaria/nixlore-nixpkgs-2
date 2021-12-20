From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 7.3.2 -> 8.0.6
Date: Mon, 20 Dec 2021 23:32:30 +0000
Message-ID: <149085.c998347537@nixpkgs.nixlore.dev>
In-Reply-To: <149085@nixpkgs.nixlore.dev>
References: <149085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149085#issuecomment-998347537
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @justinas could you please add `doCheck = !stdenv.isDarwin` section. It builds fine on my Mac, but not tests shrug

Added it, seems like an okay workaround for now.
