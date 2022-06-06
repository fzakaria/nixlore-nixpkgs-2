From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binbloom: init at 2.0
Date: Mon, 06 Jun 2022 14:07:46 +0000
Message-ID: <176521.c1147487832@nixpkgs.nixlore.dev>
In-Reply-To: <176521@nixpkgs.nixlore.dev>
References: <176521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176521#issuecomment-1147487832
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the platform to linux rather than unix as `byteswap.h` seems missing on Darwin platforms. It has been fixed upstream but not yet released in a new stable version: https://github.com/quarkslab/binbloom/issues/5
