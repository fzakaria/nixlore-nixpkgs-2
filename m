From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update aws-sam-cli, aws-sam-translator, and awscli2
Date: Mon, 20 Jun 2022 07:09:00 +0000
Message-ID: <178302.r1011787937@nixpkgs.nixlore.dev>
In-Reply-To: <178302@nixpkgs.nixlore.dev>
References: <178302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178302#pullrequestreview-1011787937
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`awscli` LGTM and borg.

If you can, upgrade awscli2 to `2.7.9`, so a future PR from won’t clash with yours.

Note that you may need to target `staging` instead of `master` because of number of rebuilds.

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging .

Reviewed-by: bryanasdev000 <bryanasdev000@users.noreply.github.com>
