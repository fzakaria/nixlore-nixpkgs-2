From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus regex substitutions have to be escaped
Date: Tue, 22 Jun 2021 15:49:24 +0000
Message-ID: <126083.c866106212@nixpkgs.nixlore.dev>
In-Reply-To: <126083@nixpkgs.nixlore.dev>
References: <126083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126083#issuecomment-866106212
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user would of course have to avoid overlaps still, but opting into a list of these with a clear description sounds acceptable, and the default (empty list -> no variables substituted) would fix all current configurations.
