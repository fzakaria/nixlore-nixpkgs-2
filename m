From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moodle-dl: init module
Date: Mon, 19 Apr 2021 07:47:35 +0000
Message-ID: <118192.c822252095@nixpkgs.nixlore.dev>
In-Reply-To: <118192@nixpkgs.nixlore.dev>
References: <118192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118192#issuecomment-822252095
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a minimal configuration to test this

would require, as far as I know:

- config for creating a moodle server
- batch-registering a test user
- batch-creating a few test courses

I have no capacity (and I doubt the moodle service module has) to implement all of that. I'm not sure how to proceed from here, as reproducibly testing it doesn't seem possible.

Maybe that is reason enough not to merge this into upstream nixpkgs at all?
