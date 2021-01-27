From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: add disableNagMessage
Date: Wed, 27 Jan 2021 17:26:46 +0000
Message-ID: <110633.c768446042@nixpkgs.nixlore.dev>
In-Reply-To: <110633@nixpkgs.nixlore.dev>
References: <110633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110633#issuecomment-768446042
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ole-tange Is the mechanism in this PR acceptable? It is false by default and requires positive action by a user to remove the notice, similar to someone setting their own alias or running `--citation` themselves. (perhaps a bit more documentation needed for the option? perhaps showing the citation in a Nix trace?)

or just not apply and maintain current behavior?
