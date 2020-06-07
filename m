From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python35: add EOL announcement
Date: Sun, 07 Jun 2020 21:19:25 +0000
Message-ID: <89761.c640281569@nixpkgs.nixlore.dev>
In-Reply-To: <89761@nixpkgs.nixlore.dev>
References: <89761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89761#issuecomment-640281569
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, it is not possible to use warnings like this because they will be printed by `nix-env` evaluation and trip up other tooling like you can see with ofborg here.
