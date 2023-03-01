From: "berksmbl" <berksmbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP extensions not working on CLI
Date: Wed, 01 Mar 2023 23:00:02 +0000
Message-ID: <218797.c1450981586@nixpkgs.nixlore.dev>
In-Reply-To: <218797@nixpkgs.nixlore.dev>
References: <218797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218797#issuecomment-1450981586
X-GitHub-Login: berksmbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix-shell -p "php82.withExtensions (pe: pe.enabled ++ [pe.all.mongodb])"`
