From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Thu, 17 Feb 2022 01:58:13 +0000
Message-ID: <158605.c1042490847@nixpkgs.nixlore.dev>
In-Reply-To: <158605@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#issuecomment-1042490847
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the default listener to listen on localhost, without tls and with x_forwarded_for. This is the default for a reverse proxying scenario, which I expect most people to use. Also this doesn't require people to set up TLS certificate and key in synapse.
