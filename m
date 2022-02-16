From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mysql: harden default configuration
Date: Wed, 16 Feb 2022 13:20:59 +0000
Message-ID: <160310.c1041485095@nixpkgs.nixlore.dev>
In-Reply-To: <160310@nixpkgs.nixlore.dev>
References: <160310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160310#issuecomment-1041485095
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went down the strange rabbit hole of MySQL installations security, and implemented two more options -- to remove default `test` database with full access from any user, and to remove default anonymous users.
