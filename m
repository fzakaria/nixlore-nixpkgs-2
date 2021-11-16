From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a simple builder for merging self-contained NixOS modules
Date: Tue, 16 Nov 2021 22:56:33 +0000
Message-ID: <145507.c970772335@nixpkgs.nixlore.dev>
In-Reply-To: <145507@nixpkgs.nixlore.dev>
References: <145507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145507#issuecomment-970772335
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does seem to be about serialization, so how about `serializeModules`?

I would suggest to remove NixOS from the name, because it can be used with any application of the module system, like home-manager, nix-darwin, arion, etc.
