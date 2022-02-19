From: "derekcollison" <derekcollison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] nats-server: add patch for CVE-2022-24450
Date: Sat, 19 Feb 2022 17:35:08 +0000
Message-ID: <160521.c1046068398@nixpkgs.nixlore.dev>
In-Reply-To: <160521@nixpkgs.nixlore.dev>
References: <160521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160521#issuecomment-1046068398
X-GitHub-Login: derekcollison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most production systems pin to a version as I am sure you are aware, and updates are a conscious decision to make, regardless if source of the code like Nix.

I understand the purpose of the stable channel, I just do not agree with it. I feel this is more accurately reflected in the project itself with releases, LTS etc.

That being said, I do not expect to sway you, and will try to make sure the unstable branch under Nix is current (its behind too at 2.7.0).

But to be clear, for our users and ecosystem, especially those using the JetStream subsystem, we will have to ask folks to stay clear of Nix stable.
