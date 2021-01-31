From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-timeout: update patch URL
Date: Sun, 31 Jan 2021 17:11:05 +0000
Message-ID: <111268.c770415105@nixpkgs.nixlore.dev>
In-Reply-To: <111268@nixpkgs.nixlore.dev>
References: <111268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111268#issuecomment-770415105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, we apparently need to add `name = "raw"` in order to make this not cause any rebuilds. Maybe you can add a comment with the reason for adding the line.

I don't mind if this causes any rebuilds and we would clean it up a bit. Python builds really fast anyway.
