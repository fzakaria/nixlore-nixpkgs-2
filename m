From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust.lib.envVars: clean up unnecessary variables
Date: Mon, 23 Oct 2023 20:27:02 +0000
Message-ID: <260167.c1775966787@nixpkgs.nixlore.dev>
In-Reply-To: <260167@nixpkgs.nixlore.dev>
References: <260167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260167#issuecomment-1775966787
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I don't want to be a jerk and mark this as changes requested, but we really really really really should not merge this.

These environment variables seem unnecessary because right now hook splicing for rust is broken.  As soon as we fix that, we're going to need these environment variables.  Please leave them until we get the hooks spliced; if they still appear unnecessary after that we can revisit this.

https://github.com/NixOS/nixpkgs/issues/263019
