From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: allow adding custom runner name suffix
Date: Sun, 19 Feb 2023 03:14:19 +0000
Message-ID: <210576.c1435831144@nixpkgs.nixlore.dev>
In-Reply-To: <210576@nixpkgs.nixlore.dev>
References: <210576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210576#issuecomment-1435831144
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there was a `github-runner@.service` template you could use any mechanism you wanted say runtime to fire off additional instances of the service using data that isn't available at build time. Additionally, using `overrideStrategy` would allow us to continue to define runners at build time as we currently do. I'm not sure what part of the problem isn't solved by this.

Maybe you're not understanding what I'm proposing?
