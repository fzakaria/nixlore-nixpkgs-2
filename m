From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lanraragi: init at 0.8.90
Date: Tue, 24 Oct 2023 01:56:08 +0000
Message-ID: <255715.r1693804617@nixpkgs.nixlore.dev>
In-Reply-To: <255715@nixpkgs.nixlore.dev>
References: <255715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255715#pullrequestreview-1693804617
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new `perlPackages`, including patches to `lanraragi` and perl modules LGTM. 

- The new `perlPackages` additions should work fine with the pending perl-updates PR #262304
- I have not tested the application or reviewed `services.lanraragi`.

Suggestion: Not a requirement, but it would be nice with some basic nixos test for this service as well.
