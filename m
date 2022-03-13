From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/switch-to-configuration: Few minor/medium improvements
Date: Sun, 13 Mar 2022 23:45:26 +0000
Message-ID: <163069.c1066209601@nixpkgs.nixlore.dev>
In-Reply-To: <163069@nixpkgs.nixlore.dev>
References: <163069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163069#issuecomment-1066209601
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The single quotes around `@installBootLoader@` clash with the single quotes in the default value https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/top-level.nix#L233
