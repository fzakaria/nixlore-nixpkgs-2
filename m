From: "Church-" <Church-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Mon, 22 Feb 2021 16:25:41 +0000
Message-ID: <112322.c783496647@nixpkgs.nixlore.dev>
In-Reply-To: <112322@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#issuecomment-783496647
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 Hey to be clear so like the host based service running in this article: https://smallstep.com/blog/diy-single-sign-on-for-ssh/

It would effectively just be a modification of @tashian's script here: https://gist.github.com/tashian/fde43668cbf6e3227fb13ef51db650b8

Set up a peer service to the CA to reach out for a host ssh cert, renew it every X days, ensure that a user authenticating with a cert matches with the host and CA, etc.

Makes SSH effectively singe-sign-on, very, very useful.
