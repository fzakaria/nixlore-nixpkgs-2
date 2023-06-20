From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow IPv6LinkLocalAddressGenerationMode in networkConfig
Date: Tue, 20 Jun 2023 19:58:21 +0000
Message-ID: <207717.c1599418290@nixpkgs.nixlore.dev>
In-Reply-To: <207717@nixpkgs.nixlore.dev>
References: <207717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207717#issuecomment-1599418290
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump again. However, considering [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md), I do wonder if keeping all of the asserts really is all that valuable. I think the maintenance burden mostly outweighs the benefits. At a minimum, asserts should probably be relaxed to warnings.
