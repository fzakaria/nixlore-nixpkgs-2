From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pleroma: fix release cookie generator
Date: Fri, 06 May 2022 17:05:40 +0000
Message-ID: <171831.c1119820822@nixpkgs.nixlore.dev>
In-Reply-To: <171831@nixpkgs.nixlore.dev>
References: <171831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171831#issuecomment-1119820822
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The erlang documentation explicitly says that the cookie mechanism is not supposed to provide any cryptographical security, just prevent accidental connection of clusters.
So I think leaving it at this fixed value of "/var/lib/pleroma/.cookie" until a proper solution has been agreed upon (in https://github.com/NixOS/nixpkgs/issues/166229) is just fine.
