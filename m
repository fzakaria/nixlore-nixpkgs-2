From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] splice.nix: add convenience functions
Date: Tue, 30 Apr 2024 16:01:20 +0000
Message-ID: <207652.c2085777557@nixpkgs.nixlore.dev>
In-Reply-To: <207652@nixpkgs.nixlore.dev>
References: <207652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207652#issuecomment-2085777557
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just lost some time because this broke on a dot in an attribute name. Yes, that is a preverse edge case, but `splitAttrByPath` taking a list is a *good* thing, and I think we should just do that rather than try to pas a string with `dot` notation.
