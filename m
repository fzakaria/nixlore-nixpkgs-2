From: "xvello" <xvello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent: Update to v7
Date: Sun, 20 Feb 2022 17:16:06 +0000
Message-ID: <105221.c1046282511@nixpkgs.nixlore.dev>
In-Reply-To: <105221@nixpkgs.nixlore.dev>
References: <105221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105221#issuecomment-1046282511
X-GitHub-Login: xvello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heya @bojanrajkovic, I stopped my investigation at the rt-loader dependency and did not have the patience to try packaging it.

Instead, I worked around the issue by running the official docker image in podman containers. I managed to get journald logs tailing and network metrics (with `--network=host`) and moved on. If you want, I can cleanup my derivation and post it as a gist.
