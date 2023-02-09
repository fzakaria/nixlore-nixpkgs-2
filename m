From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: allow ExecStartPre additions
Date: Thu, 09 Feb 2023 00:11:54 +0000
Message-ID: <215407.r1290212145@nixpkgs.nixlore.dev>
In-Reply-To: <215407@nixpkgs.nixlore.dev>
References: <215407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215407#pullrequestreview-1290212145
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding an option like `services.onlyoffice.settings` that uses `pkgs.formats.json` to add things to `/run/onlyoffice/config/default.json` would make more sense.
