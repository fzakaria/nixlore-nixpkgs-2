From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.google-auth: 2.17.3 -> 2.18.1
Date: Fri, 19 May 2023 05:53:58 +0000
Message-ID: <232663.c1554046979@nixpkgs.nixlore.dev>
In-Reply-To: <232663@nixpkgs.nixlore.dev>
References: <232663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232663#issuecomment-1554046979
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke build of various `python3Packages.google-cloud-*` &ndash; I think most of the regressions shown in https://hydra.nixos.org/eval/1795238#tabs-now-fail

EDIT: this comparison is on master, so it might be a better reference:
https://hydra.nixos.org/eval/1795231#tabs-now-fail
