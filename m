From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: 7.0.3.1 -> 7.0.4.2
Date: Mon, 21 Dec 2020 10:43:49 +0000
Message-ID: <107300.c748905712@nixpkgs.nixlore.dev>
In-Reply-To: <107300@nixpkgs.nixlore.dev>
References: <107300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107300#issuecomment-748905712
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I don't just check the things done boxes without actually doing them.

Sorry if it looked like distrust which it is not, it is just that there are problems that still appear after the submitter have built succesfully.

The problem is that the fixed-output derivations can sometimes succeed to build if you have something with that hash and name but obtained from a different URL, and sometimes there's upstream changing tarballs or moving the download server or something. In all such cases a local nix-build will still succeed for you. I surely believe you have properly done everything you report as succesful; I just want to get a confirmation that none of the unfortunately-not-that-weird cases that are very much more annoying to check locally than via a rebuild elsewhere has happenned and gone unnoticed.
