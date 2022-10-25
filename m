From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deltachat-desktop: build fails
Date: Tue, 25 Oct 2022 03:00:34 +0000
Message-ID: <195741.c1289911669@nixpkgs.nixlore.dev>
In-Reply-To: <195741@nixpkgs.nixlore.dev>
References: <195741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195741#issuecomment-1289911669
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is with version 1.86.0 of lib, I tried using pkgs.libdeltachat and seams to work well.
Any reason to use 1.86 version of lib while pkgs.libdetachat is at 1.97.0?
