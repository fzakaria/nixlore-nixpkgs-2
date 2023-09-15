From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: add systemd hardening directives
Date: Fri, 15 Sep 2023 05:30:36 +0000
Message-ID: <255227.c1720699799@nixpkgs.nixlore.dev>
In-Reply-To: <255227@nixpkgs.nixlore.dev>
References: <255227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255227#issuecomment-1720699799
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not use the postfix file in the official Gentoo repo: https://github.com/gentoo/gentoo/blob/17d3ba5e9c2b0d3b2acbf74db127d64b579edd93/mail-mta/postfix/files/postfix.service

This PR is intended to use the same hardening as Gentoo's, but via NixOS's `systemd.services` attributes. Are you suggesting that we inline the file from Gentoo's repo?
