From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] splice.nix: add convenience functions
Date: Sun, 25 Dec 2022 10:31:11 +0000
Message-ID: <207652.r1229728371@nixpkgs.nixlore.dev>
In-Reply-To: <207652@nixpkgs.nixlore.dev>
References: <207652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207652#pullrequestreview-1229728371
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe use a single parameter name for all these `steamPackagesAttr`, `pythonAttr`, ... such as `selfAttr`?

Also, some spliced packages don't expose this attribute. That means it is not possible to *add a variant* through overriding as the overridden version will use the attribute corresponding to the original variant.
