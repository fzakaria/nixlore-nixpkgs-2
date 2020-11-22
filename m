From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 22 Nov 2020 21:32:36 +0000
Message-ID: <89572.c731850547@nixpkgs.nixlore.dev>
In-Reply-To: <89572@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#issuecomment-731850547
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 13:14 22.11.20, risson wrote:
> Isn't that already tested by `test that we can use the unbound control socket`?

That only tests the local unix socket not the certificate based
authentication that you added in this PR.
