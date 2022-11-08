From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rss2email: remove unnecessary cfg file indirection to fix test
Date: Tue, 08 Nov 2022 11:33:40 +0000
Message-ID: <200108.c1307066915@nixpkgs.nixlore.dev>
In-Reply-To: <200108@nixpkgs.nixlore.dev>
References: <200108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200108#issuecomment-1307066915
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rss2email used to require a mutable config file in order to execute properly, so the config file needed to be outside the store at the time.

Did you manually check that everything still works fine with this change?
