From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Wed, 08 Jun 2022 00:10:23 +0000
Message-ID: <170953.c1149298676@nixpkgs.nixlore.dev>
In-Reply-To: <170953@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#issuecomment-1149298676
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion is to remove the NixOS module for now, add `meta` to all packages and then those can probably be merged.
In a follow-up PR we can figure out the final details for the module and I'll assist with getting that merged fast.
