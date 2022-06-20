From: "lrworth" <lrworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update aws-sam-cli, aws-sam-translator, and awscli2
Date: Mon, 20 Jun 2022 08:07:48 +0000
Message-ID: <178302.c1160112936@nixpkgs.nixlore.dev>
In-Reply-To: <178302@nixpkgs.nixlore.dev>
References: <178302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178302#issuecomment-1160112936
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you can, upgrade awscli2 to `2.7.9`, so a future PR from won’t clash with yours.

Good suggestion, done.

> Note that you may need to target `staging` instead of `master` because of number of rebuilds.

I don't understand why this change incurs so many rebuilds, but I rebased anyway.
