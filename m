From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: init at 3.0.2
Date: Fri, 14 Jul 2023 22:02:48 +0000
Message-ID: <243027.c1636492111@nixpkgs.nixlore.dev>
In-Reply-To: <243027@nixpkgs.nixlore.dev>
References: <243027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243027#issuecomment-1636492111
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for figuring that out @natsukium and @reckenrode ! I've added the change to the `buildInputs` and a patch for the `package-lock.json`. It builds for me on Linux, let's see if Darwin works...
