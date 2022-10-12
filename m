From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: drop alias, don't throw
Date: Wed, 12 Oct 2022 18:36:17 +0000
Message-ID: <192870.c1276579529@nixpkgs.nixlore.dev>
In-Reply-To: <192870@nixpkgs.nixlore.dev>
References: <192870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192870#issuecomment-1276579529
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not okay! With https://github.com/NixOS/nixpkgs/pull/192681 and this PR you're removing an attribute in a single release that didn't even give a warning beforehand!

This PR needs to be reverted, and tbh https://github.com/NixOS/nixpkgs/pull/192681 needs to be changed too. Deprecation first needs a warning before it can become an error.
