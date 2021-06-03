From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: use one line per IP in /etc/hosts
Date: Thu, 03 Jun 2021 10:58:11 +0000
Message-ID: <119236.c853781824@nixpkgs.nixlore.dev>
In-Reply-To: <119236@nixpkgs.nixlore.dev>
References: <119236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119236#issuecomment-853781824
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Florian Klink ***@***.***> writes:

> I'm not quite sure what's the state of this PR, considering its draft
> status and
> https://github.com/NixOS/nixpkgs/pull/119236#issuecomment-819733458.
>
> @alyssais is there a need to switch to another hostname implementation?

Yes, the hostname implementation that we're using does the wrong thing,
and will report an incorrect value for --fqdn if we fix the hosts file
like this PR does.

I haven't pursued this further, because I haven't had the energy to push
through a change like "switch our default hostname implementation".
