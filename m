From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmail: fix calling ext. applications
Date: Sun, 20 Jun 2021 14:44:47 +0000
Message-ID: <108824.c864565485@nixpkgs.nixlore.dev>
In-Reply-To: <108824@nixpkgs.nixlore.dev>
References: <108824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108824#issuecomment-864565485
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's how I understand it. The kontact derivation doesn't take kmail as an input, but takes `kparts` and then probably makes a run-time discovery (yay, impure) of what PIM components are available.
