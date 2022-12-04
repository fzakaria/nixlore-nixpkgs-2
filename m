From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: declarative creation of buckets/groups/policies/users (#89559)
Date: Sun, 04 Dec 2022 14:48:44 +0000
Message-ID: <164235.c1336430809@nixpkgs.nixlore.dev>
In-Reply-To: <164235@nixpkgs.nixlore.dev>
References: <164235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164235#issuecomment-1336430809
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately some applications don't differentiate between state and configuration. Some applications use configuration to initially define state. Not always easy to reconcile this with `nix` philosophy.

> I'm having trouble pinpointing the difference between a S3 bucket that is declaratively configured to "be there" as part of a setup and something like e.g. a virtual host in nginx, which is considered part of the configuration.

For the purpose of this conversation let's ask a simple questions for each scenario: Can your S3 bucket or virtual host ever deviate from what is described in `nix`?
