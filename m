From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Thu, 08 Feb 2024 20:46:43 +0000
Message-ID: <245155.c1934907645@nixpkgs.nixlore.dev>
In-Reply-To: <245155@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#issuecomment-1934907645
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about setting `default = if dbtype == "sqlite" then null else "nextcloud";` and a `defaultText` to make sure the manual doesn't depend on the system configuration?

See also https://github.com/NixOS/nixpkgs/pull/286172 as inspiration.
