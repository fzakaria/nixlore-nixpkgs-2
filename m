From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Thu, 27 Oct 2022 07:06:40 +0000
Message-ID: <197185.rc1006478239@nixpkgs.nixlore.dev>
In-Reply-To: <197185.patch.965665f7888c@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev> <197185.patch.965665f7888c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#discussion_r1006478239
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js
> @@ -1,14 +1,14 @@
>  #!/usr/bin/env node

Would be nice to mention how it was formatted in the commit message.

I believe the choice of single quotes and omission of return values was intentional but if we can rely on auto-formatter, that will allow us to write code without having to think about low level things like syntax so :+1: from me.
