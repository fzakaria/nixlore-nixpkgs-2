From: "karantan" <karantan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm` creates a master process for every pool
Date: Fri, 06 Nov 2026 08:39:56 +0000
Message-ID: <111570.c6680814080@nixpkgs.nixlore.dev>
In-Reply-To: <111570@nixpkgs.nixlore.dev>
References: <111570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111570#issuecomment-6680814080
X-GitHub-Login: karantan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given the background of recent https://en.wikipedia.org/wiki/PHP2Shell vulnerabilities, isolate master process for each pool should be keep, and the master process should be rootless.

I would say fixing the underlying problem (i.e., a bug in PHP) is the solution for the PHP2Shell vuln, not isolating the master process.
