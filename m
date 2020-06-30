From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nut: nut-scanner can't find dynamic libraries at runtime
Date: Tue, 30 Jun 2020 08:55:39 +0000
Message-ID: <91730.c651657481@nixpkgs.nixlore.dev>
In-Reply-To: <91730@nixpkgs.nixlore.dev>
References: <91730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91730#issuecomment-651657481
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lodi brr, I don't understand why they implemented their own dynamic linker.

I'd propose reaching out to upstream, if some of that behaviour can be changed - otherwise, we could ship a patch downstream in nixpkgs, replacing some of the paths with dependencies (patch replacing with placeholder, `substituteAll` before applying, like done in the `bazel` derivation)
