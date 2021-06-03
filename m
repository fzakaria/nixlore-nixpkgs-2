From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: Update update.py for the upstream change in repo name
Date: Thu, 03 Jun 2021 20:56:51 +0000
Message-ID: <101992.c854173851@nixpkgs.nixlore.dev>
In-Reply-To: <101992@nixpkgs.nixlore.dev>
References: <101992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101992#issuecomment-854173851
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the slow response. I don't think this is necessary, since we remove the proprietary code when we build the `gitlab` package. At least, GitLab said that the all proprietary code was relegated to the `ee` directory in the repo and that the `-foss` repo is just a read-only version of it with the `ee` directory filtered out. Did this change?
