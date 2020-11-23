From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kresd service: switch .listenDoH to new implementation
Date: Mon, 23 Nov 2020 13:09:42 +0000
Message-ID: <103633.c732151471@nixpkgs.nixlore.dev>
In-Reply-To: <103633@nixpkgs.nixlore.dev>
References: <103633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103633#issuecomment-732151471
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback; I'll post more details later.

Detail: `kind = 'doh'` didn't go away in kresd 5.2.0, so it's possible to keep using that (i.e. it's possible to just revert this PR - or avoid using `.listenDoH` and configure it in `.extraConfig`).
