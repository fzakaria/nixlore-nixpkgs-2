From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polybar fails to build
Date: Mon, 14 Jun 2021 10:25:55 +0000
Message-ID: <125551.c860575943@nixpkgs.nixlore.dev>
In-Reply-To: <125551@nixpkgs.nixlore.dev>
References: <125551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125551#issuecomment-860575943
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual issue was broken nix-daemon due to https://github.com/NixOS/nixpkgs/issues/124215. Fortunately, there's a workaround.
