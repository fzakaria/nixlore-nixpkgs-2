From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ability to change permissions of user home directory
Date: Mon, 12 Jul 2021 21:03:10 +0000
Message-ID: <129885.c878593134@nixpkgs.nixlore.dev>
In-Reply-To: <129885@nixpkgs.nixlore.dev>
References: <129885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129885#issuecomment-878593134
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Armoken I haven't ever used `home-manager`, but I can't see any reason why it would prevent that. If your home directory already exists you shouldn't **need** `createHome = true` anymore. Please let me know if this workaround helps you or not.
