From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman-dnsname: init
Date: Sun, 30 May 2021 00:13:23 +0000
Message-ID: <124589.rc641998497@nixpkgs.nixlore.dev>
In-Reply-To: <124589.rc641429021@nixpkgs.nixlore.dev>
References: <124589@nixpkgs.nixlore.dev> <124589.rc641429021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124589#discussion_r641998497
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman-dnsname.nix b/nixos/tests/podman-dnsname.nix
> @@ -0,0 +1,42 @@
> +import ./make-test-python.nix (

As it isn't core functionality I think the test itself should be separate.

I'm going to look at making changes to how the tests are set in the packages as I'd still like for everything to be tested consistently and I don't want to update a bunch of packages every time we add a test.
