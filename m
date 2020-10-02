From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Conform with RFC 1123 in networking.hostName
Date: Fri, 02 Oct 2020 13:21:45 +0000
Message-ID: <99329.r501129039@nixpkgs.nixlore.dev>
In-Reply-To: <99329@nixpkgs.nixlore.dev>
References: <99329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99329#pullrequestreview-501129039
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> RFC 1123 updates RFC 952

The way I see it is that they're different "standards" (domain names vs. requirements for Internet hosts) and RFC 1123 isn't listed as an update of [RFC 1035](https://tools.ietf.org/html/rfc1035) (but I didn't read them so I might be missing something). However, it still seems to be considered an amendment or even update depending on the source.

But in any case I'm fine with this change (RFC 1123 seems more appropriate) though I'm not sure if we really need it and if e.g. some (old) software might misbehave if the hostname starts with a digit.

I'll give this a slight approval but I don't want to make the final decision here.

Reviewed-by: primeos <primeos@users.noreply.github.com>
