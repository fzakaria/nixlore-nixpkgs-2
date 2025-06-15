From: "mirror230469" <mirror230469@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sun, 15 Jun 2025 20:00:28 +0000
Message-ID: <260006.c2974666659@nixpkgs.nixlore.dev>
In-Reply-To: <260006@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#issuecomment-2974666659
X-GitHub-Login: mirror230469
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This great module need to be merged. But it is complicated for me.

one question
How can I define `disco_item` in this case?

https://prosody.im/doc/modules/mod_http_file_share#discovery

>If, however, your component domain is not a direct subdomain (e.g. upload.example.net or upload.foo.example.org) then you will need to specifically add that the component to your VirtualHost’s disco_items so that clients can find it.
>
> Manual configuration to allow clients on a VirtualHost to discover an upload component that is not a direct subdomain:
