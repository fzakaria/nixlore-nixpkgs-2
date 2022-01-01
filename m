From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: remove archived providers
Date: Sat, 01 Jan 2022 20:27:37 +0000
Message-ID: <153015.c1003613487@nixpkgs.nixlore.dev>
In-Reply-To: <153015@nixpkgs.nixlore.dev>
References: <153015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153015#issuecomment-1003613487
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cobbler` and `ignition` aren't "blessed" continuations of the original provider.

https://github.com/terraform-providers/terraform-provider-cobbler
https://github.com/cobbler/terraform-provider-cobbler
https://github.com/terraform-providers/terraform-provider-ignition
https://github.com/community-terraform-providers/terraform-provider-ignition

Example of an "official" continuation:
https://github.com/terraform-providers/terraform-provider-auth0 (moved to hashicorp org) which then links to a new repo https://github.com/alexkappa/terraform-provider-auth0 with the same name.

I don't really have any objection to using them I just didn't want to make the decision myself to change to something that wasn't "official". I figured if someone still wants them they can be readded and we can make a decision if they should use the same name then.
