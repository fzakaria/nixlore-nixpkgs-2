From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent does not include integration/plugins
Date: Sun, 21 May 2023 01:25:47 +0000
Message-ID: <222932.c1556058445@nixpkgs.nixlore.dev>
In-Reply-To: <222932@nixpkgs.nixlore.dev>
References: <222932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222932#issuecomment-1556058445
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a good chance that `pkgs.python` can be removed from there with no impact. We recently did so for the systemd service.
