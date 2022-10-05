From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: Various fixes
Date: Wed, 05 Oct 2022 21:54:36 +0000
Message-ID: <191861.c1269021524@nixpkgs.nixlore.dev>
In-Reply-To: <191861@nixpkgs.nixlore.dev>
References: <191861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191861#issuecomment-1269021524
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> re: "This does not completely cover the work accountHash does to ensure that a new account is registered when account related options are changed."
> 
> What is this referencing, the new mechanism?

So accountHash works to ensure that we are putting accounts for particular configurations in their own folder. The check for an existing cert file is solving a different issue, that's what I'm implying. Does that make sense?
