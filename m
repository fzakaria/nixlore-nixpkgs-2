From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-timeout: update patch URL
Date: Sun, 31 Jan 2021 07:13:47 +0000
Message-ID: <111268.r579861044@nixpkgs.nixlore.dev>
In-Reply-To: <111268@nixpkgs.nixlore.dev>
References: <111268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111268#pullrequestreview-579861044
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to change the commit message.

Also, we apparently need to add `name = "raw"` in order to make this not cause any rebuilds. Maybe you can add a comment with the reason for adding the line.
