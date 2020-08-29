From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Nikola: fix tests
Date: Sat, 29 Aug 2020 20:31:11 +0000
Message-ID: <95549.c683338775@nixpkgs.nixlore.dev>
In-Reply-To: <95549@nixpkgs.nixlore.dev>
References: <95549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95549#issuecomment-683338775
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update on this PR: I think I'll open a new PR upgrading Nikola. This avoids having to use a custom patch as done in the current PR.

Right now, building Nikola in master fails because piexif, one of its dependencies, fails too. https://github.com/hMatoba/Piexif/issues/108 describes the problem. I'm waiting for a response to that issue in order to proceed.
