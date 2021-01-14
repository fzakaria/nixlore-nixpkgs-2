From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Thu, 14 Jan 2021 23:07:30 +0000
Message-ID: <108739.r568699049@nixpkgs.nixlore.dev>
In-Reply-To: <108739@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#pullrequestreview-568699049
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Quoting myself [from yesterday](https://github.com/NixOS/nixpkgs/pull/108739#issuecomment-759886533):

> With the current module the user would have a very hard time knowing about this.

The intention being that the option listing should give a good idea of how the module can be configured for common use cases. This is also [mentioned in the RFC](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-1).

And this is the reason why I wish to have a design as described in the linked comment, it allows the users to discover the `services.redshift.{useGeoclue,{dusk,dawn}Time,longitude,latitude}` options.
