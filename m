From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Wed, 16 Jun 2021 08:50:36 +0000
Message-ID: <116181.r684896062@nixpkgs.nixlore.dev>
In-Reply-To: <116181@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#pullrequestreview-684896062
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add `doCheck = false` with a comment about nonexisting tests.

This seems to only be a command-link tool, so it shouldn't be in `pythonPackages`.
