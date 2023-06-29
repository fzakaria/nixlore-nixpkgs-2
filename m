From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blst: init at 0.3.10
Date: Thu, 29 Jun 2023 13:52:49 +0000
Message-ID: <220486.r1505348204@nixpkgs.nixlore.dev>
In-Reply-To: <220486@nixpkgs.nixlore.dev>
References: <220486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220486#pullrequestreview-1505348204
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are still two minor things to fix:

1. Don't create the attribute `name` yourself, it will be created automatically from the `pname` and `version` attributes.
2. Your commit message should be: `blst: init at 0.3.10`
