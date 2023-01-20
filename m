From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/graalvm: add graaljs installable
Date: Fri, 20 Jan 2023 15:37:26 +0000
Message-ID: <209060.c1398571493@nixpkgs.nixlore.dev>
In-Reply-To: <209060@nixpkgs.nixlore.dev>
References: <209060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209060#issuecomment-1398571493
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to regenerate the lock file too, not just add the products. This is what the `update.nix` script does.
