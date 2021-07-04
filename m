From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 24.0.2 -> 24.0.3
Date: Sun, 04 Jul 2021 10:54:44 +0000
Message-ID: <128544.c873565036@nixpkgs.nixlore.dev>
In-Reply-To: <128544@nixpkgs.nixlore.dev>
References: <128544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128544#issuecomment-873565036
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I think this is a flaky test, looking at the logs the errors are similar to [these](https://github.com/NixOS/nixpkgs/pull/126911#issuecomment-861193349). Since they're related to erlang distribution, I wonder if the fact we only see this on darwin has something to do with the differences in nix's sandboxing between linux and darwin.
