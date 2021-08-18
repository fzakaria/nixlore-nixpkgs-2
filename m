From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: 4.25.4 -> 4.25.5
Date: Wed, 18 Aug 2021 03:01:08 +0000
Message-ID: <134599.r732391296@nixpkgs.nixlore.dev>
In-Reply-To: <134599@nixpkgs.nixlore.dev>
References: <134599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134599#pullrequestreview-732391296
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is unfree software and cannot look into upstream code.

Changelog seems good (https://github.com/symfony/cli/releases/tag/v4.25.5):

> - Fix Mercure env vars

Builds and runs, prints two warnings when building: `patchelf: cannot find section '.dynamic'. The input file is most likely statically linked` but that shouldn't be an issue I guess.

![](https://user-images.githubusercontent.com/20080233/129829882-d7041746-cfe3-40d1-bfc9-a8e7b1e844b5.png)

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
