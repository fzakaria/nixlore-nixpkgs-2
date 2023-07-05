From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: limit parallelism to 4 cores to be improve stability, formatting
Date: Wed, 05 Jul 2023 12:44:25 +0000
Message-ID: <241184.c1621685133@nixpkgs.nixlore.dev>
In-Reply-To: <241184@nixpkgs.nixlore.dev>
References: <241184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241184#issuecomment-1621685133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream uses two jobs https://github.com/matrix-org/synapse/blob/4cf9f92f395e8c448b94eccb48fbfe2e7e61d7cd/.github/workflows/latest_deps.yml#L103
