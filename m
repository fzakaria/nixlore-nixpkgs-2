From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana-agent: update example to merge with defaults
Date: Sun, 26 Jun 2022 11:57:29 +0000
Message-ID: <178298.c1166509144@nixpkgs.nixlore.dev>
In-Reply-To: <178298@nixpkgs.nixlore.dev>
References: <178298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178298#issuecomment-1166509144
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think for most people, the assumption would be that new config values would get merged into the default. And they would have to use something like mkForce to explicitly replace the default value.

How can we change the option so it would work that way?
