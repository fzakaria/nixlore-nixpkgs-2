From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite-pro: init at 2022.3.4
Date: Wed, 01 May 2024 02:32:42 +0000
Message-ID: <168414.c2087888022@nixpkgs.nixlore.dev>
In-Reply-To: <168414@nixpkgs.nixlore.dev>
References: <168414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168414#issuecomment-2087888022
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `burpsuite` currently added supports pro if it's overridden with `proEdition = true`, yes. i'm happy to change the mechanism if there's a preferred alternative, however given they're both a .jar straight from the vendor i figured it'd be better to wrap them in one.
