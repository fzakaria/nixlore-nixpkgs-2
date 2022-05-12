From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.httpie-ntlm: init at 1.0.2
Date: Thu, 12 May 2022 08:53:20 +0000
Message-ID: <169302.c1124709132@nixpkgs.nixlore.dev>
In-Reply-To: <169302@nixpkgs.nixlore.dev>
References: <169302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169302#issuecomment-1124709132
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now I know what the problem is: You are using httpie which is outside of python3Packages. You cannot draw httpie in like that. I think the best solution is to move the plugin out of python3Packages or httpie back in.

@SuperSandro2000 Thanks for you patience :-) I have now made `httpie` available as an python package, have also updated it to latest version. Now everything seems to work as expected.
