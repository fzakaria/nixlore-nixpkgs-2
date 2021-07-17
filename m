From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Midnight Commander references to an unexistent store path
Date: Sat, 17 Jul 2021 21:35:13 +0000
Message-ID: <130471.c881962909@nixpkgs.nixlore.dev>
In-Reply-To: <130471@nixpkgs.nixlore.dev>
References: <130471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130471#issuecomment-881962909
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mc probably saves cache in /tmp

Unfortunately it's not the case - I completely cleared /tmp and still have this problem.

> try deleting /tmp/mc-kurnevsky

mc removes these scripts from `/tmp/mc-username` immediately after executing.
