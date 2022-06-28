From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: update docs
Date: Tue, 28 Jun 2022 11:05:16 +0000
Message-ID: <178858.r1021542897@nixpkgs.nixlore.dev>
In-Reply-To: <178858@nixpkgs.nixlore.dev>
References: <178858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178858#pullrequestreview-1021542897
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good for a base configuration!

Only thing is that you should also proxy `/_synapse/client` since it is used for things like password resets and SSO
