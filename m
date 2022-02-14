From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 14 Feb 2022 18:56:50 +0000
Message-ID: <158605.r882009050@nixpkgs.nixlore.dev>
In-Reply-To: <158605@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#pullrequestreview-882009050
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good really! Just a few comments

I also noticed that in the systemd unit https://github.com/NixOS/nixpkgs/blob/79807fc4f0987f1bc5c5ffb5eb60e925de71028b/nixos/modules/services/misc/matrix-synapse.nix#L718

we dont use extraConfigs, is this on purpose? It's a 5 year old line, I kind of suspect it's not
