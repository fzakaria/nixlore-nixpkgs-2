From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: Fix #154775, add test
Date: Thu, 13 Jan 2022 21:06:54 +0000
Message-ID: <154791.c1012515982@nixpkgs.nixlore.dev>
In-Reply-To: <154791@nixpkgs.nixlore.dev>
References: <154791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154791#issuecomment-1012515982
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't adguardhome default to 9.9.9.9? If we also chose that with the new option then that'd be OK imo.

Otherwise I think it's ok to merge as is, a user who only sets one option (already rare enough) can find the explanation by searching for it in the issues tab of nixpkgs - which was my first thought when I had the error.
