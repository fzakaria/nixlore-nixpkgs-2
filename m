From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config.allowAliases: add NIXPKGS_ALLOW_ALIASES to have an easy way to
Date: Thu, 17 Nov 2022 13:17:33 +0000
Message-ID: <201619.c1318622071@nixpkgs.nixlore.dev>
In-Reply-To: <201619@nixpkgs.nixlore.dev>
References: <201619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201619#issuecomment-1318622071
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think one of the reasons we have many alias usages in nixpkgs is because it's not easy to disable aliases

OfBorg is currently counterproductive for at least two alias problems.

 1. Flag deprecation warnings as errors
 2. Allow the use of aliases internally in Nixpkgs

Where (2) makes (1) even worse.

Issue:
 - https://github.com/NixOS/ofborg/issues/575
