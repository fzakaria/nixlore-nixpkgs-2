From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Fri, 28 Jan 2022 17:04:54 +0000
Message-ID: <157046.c1024425303@nixpkgs.nixlore.dev>
In-Reply-To: <157046@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#issuecomment-1024425303
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is a great example. The entire configuration file can be specified via nix attributes - very convenient.

I did a variant of that to allow arbitrary overrides, what do you think about that?

I am leaning towards keeping a lot of the Nix "options" as they help fixing some of the poor configuration design we did in the beginning of `headscale`.
