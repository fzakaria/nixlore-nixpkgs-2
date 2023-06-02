From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Fri, 02 Jun 2023 23:54:47 +0000
Message-ID: <221318.c1574445198@nixpkgs.nixlore.dev>
In-Reply-To: <221318@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#issuecomment-1574445198
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saving the release notes entry here.

> - The `matrix-synapse` package does not accept the `enableSystemd` and `enableRedis` arguments anymore. All extras can now instead be configured from [`services.matrix-synapse.extras`](#opt-services.matrix-synapse.extras). Most of them will automatically be discovered and installed, when the relevant configuration sections are present.
