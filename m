From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Thu, 03 Mar 2022 18:26:23 +0000
Message-ID: <157056.c1058355132@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#issuecomment-1058355132
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's confusing and bad for UX

It's supposed to be an end user thing!

> What exactly is the problem with putting one's own functions in `my-lib` or whatever, instead of globally injecting it into `lib`?

`{ lib, my-lib, ... }: with lib; with my-lib; ...` is just awful
