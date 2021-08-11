From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: pam_mkhomedir umask to 0077
Date: Wed, 11 Aug 2021 11:04:09 +0000
Message-ID: <133006.c896732739@nixpkgs.nixlore.dev>
In-Reply-To: <133006@nixpkgs.nixlore.dev>
References: <133006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133006#issuecomment-896732739
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change LGTM, and I agree it's a good idea to use 0077 by default.
Or maybe even make an option out of it...

The commit message should be split into title+body, though.
