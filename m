From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.6.3 -> 2.6.4
Date: Tue, 02 Feb 2021 10:17:16 +0000
Message-ID: <111627.c771529430@nixpkgs.nixlore.dev>
In-Reply-To: <111627@nixpkgs.nixlore.dev>
References: <111627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111627#issuecomment-771529430
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you have some wrong sources in your store? You could delete the `result` folder and all garbage collector roots, and then run `nix-collect-garbage`?
