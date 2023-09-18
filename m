From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Mon, 18 Sep 2023 14:39:59 +0000
Message-ID: <246115.rc1328834531@nixpkgs.nixlore.dev>
In-Reply-To: <246115.patch.18ca8b21e291@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.patch.18ca8b21e291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1328834531
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/expected.txt b/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/expected.txt

Does the library support pretty printing?
Easily readable files are not technically required, but if you do need to open one of these, it would be a lot nicer with at least a few more line breaks. Troubleshooting is annoying enough as is ;)

(but only do it if the library can do it for you)
