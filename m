From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/redmine: Rework module
Date: Thu, 01 Dec 2022 15:41:48 +0000
Message-ID: <171930.c1333958516@nixpkgs.nixlore.dev>
In-Reply-To: <171930@nixpkgs.nixlore.dev>
References: <171930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171930#issuecomment-1333958516
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the manual build -- please switch all of the `services.redmine.components.*` documentation to use `lib.mdDoc`.
