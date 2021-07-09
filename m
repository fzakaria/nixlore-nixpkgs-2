From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions for creating package tests
Date: Fri, 09 Jul 2021 12:46:15 +0000
Message-ID: <120534.c877160838@nixpkgs.nixlore.dev>
In-Reply-To: <120534@nixpkgs.nixlore.dev>
References: <120534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120534#issuecomment-877160838
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're run by ofborg, but not by hydra, as far as I know.

This means problems in changed dependencies can go unnoticed until someone/something changes the package with a PR.
