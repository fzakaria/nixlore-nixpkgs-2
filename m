From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Sun, 07 Jun 2020 19:04:07 +0000
Message-ID: <89178.c640264325@nixpkgs.nixlore.dev>
In-Reply-To: <89178@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#issuecomment-640264325
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm really surprised with the Postfix team recommendation and I'm wondering if we are not missing something...

I guess because it's another use case. I don't think the main reason is encryption, I guess the main use case of client certificates is the same as in webserver world - To limit or ensure that a client is the client which is allowed to use a server. Like authorized keys for ssh.

I'd bet if you check your logs you don't find any situation your server offered a client certificate and it was accepted.
