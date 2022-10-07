From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Fri, 07 Oct 2022 13:01:07 +0000
Message-ID: <192285.c1271562496@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1271562496
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When encountering issues with configuring the database in an idempotent fashion, the creators of the matrix-synapse module opted to not configure the database at all, leaving that to the user. Perhaps we could go the same way concerning database configuration.

As for nginx, I re-read the previous guide again and I think I should retract my note about potential easy-mode reverse proxy option, as the config seems trivial.

As a result, I have no more concerns about this module.
