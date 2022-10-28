From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vdirsyncer: fix description
Date: Fri, 28 Oct 2022 10:41:36 +0000
Message-ID: <198247.c1294839773@nixpkgs.nixlore.dev>
In-Reply-To: <198247@nixpkgs.nixlore.dev>
References: <198247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198247#issuecomment-1294839773
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`literalMD` is meant to be used for `defaultText` and `example` (to give a "literal" documentation string instead of a Nix value), while `mdDoc` is for `description`.
