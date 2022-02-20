From: "bojanrajkovic" <bojanrajkovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent: Update to v7
Date: Sun, 20 Feb 2022 17:59:57 +0000
Message-ID: <105221.c1046290164@nixpkgs.nixlore.dev>
In-Reply-To: <105221@nixpkgs.nixlore.dev>
References: <105221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105221#issuecomment-1046290164
X-GitHub-Login: bojanrajkovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, would love that — there were a couple things I was missing when
running it as a container that I was wanting to capture: host
CPU/memory/network metrics and containers. Everything else seemed to work
more or less OK.

On Sun, Feb 20, 2022 at 12:16 PM Xavier Vello ***@***.***>
wrote:

> Heya @bojanrajkovic <https://github.com/bojanrajkovic>, I stopped my
> investigation at the rt-loader dependency and did not have the patience to
> try packaging it.
>
> Instead, I worked around the issue by running the official docker image in
> podman containers. I managed to get journald logs tailing and network
> metrics (with --network=host) and moved on. If you want, I can cleanup my
> derivation and post it as a gist.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/105221#issuecomment-1046282511>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAA3BGZPPYVTA6AAXUOFE3TU4EOWDANCNFSM4UFWU7WQ>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
