From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cryptpad: allow config with attrset
Date: Tue, 06 Jun 2023 08:07:34 +0000
Message-ID: <89384.c1578142435@nixpkgs.nixlore.dev>
In-Reply-To: <89384@nixpkgs.nixlore.dev>
References: <89384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89384#issuecomment-1578142435
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could restore it if we want to, cryptpad is now using NodeJS 16... but NodeJS 16 is [EOL in 3 months](https://endoflife.date/nodejs). Maybe we should revisit this as soon as they switched to NodeJS 18.
