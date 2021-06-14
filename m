From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make GIO_EXTRA_MODULES a session variable
Date: Mon, 14 Jun 2021 12:32:28 +0000
Message-ID: <126832.c860647088@nixpkgs.nixlore.dev>
In-Reply-To: <126832@nixpkgs.nixlore.dev>
References: <126832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126832#issuecomment-860647088
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might potentially cause conflicts if someone sets `environment.variables.GIO_EXTRA_MODULES` manually,  see https://github.com/NixOS/nixpkgs/issues/122244. But not much we can do about that.
