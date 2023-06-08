From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: init at 1.0.0
Date: Thu, 08 Jun 2023 17:17:43 +0000
Message-ID: <236675.c1583053981@nixpkgs.nixlore.dev>
In-Reply-To: <236675@nixpkgs.nixlore.dev>
References: <236675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236675#issuecomment-1583053981
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the program is trying to creating a symlink in nix store, which is of course disallowed.
