From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flake8: fix dependencies
Date: Thu, 25 Jun 2020 11:42:43 +0000
Message-ID: <90366.c649489118@nixpkgs.nixlore.dev>
In-Reply-To: <90366@nixpkgs.nixlore.dev>
References: <90366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90366#issuecomment-649489118
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works on python3.8 because importlib_metadata is in stdlib, for python3.7 it's a separate library https://github.com/NixOS/nixpkgs/pull/90366/files#diff-9c09aa30a0ca61fd3e14aba395286af9R20
