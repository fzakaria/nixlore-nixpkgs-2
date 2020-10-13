From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Wordpress improvements
Date: Tue, 13 Oct 2020 20:49:45 +0000
Message-ID: <96910.c708001062@nixpkgs.nixlore.dev>
In-Reply-To: <96910@nixpkgs.nixlore.dev>
References: <96910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96910#issuecomment-708001062
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse The changes itself would be backwards compatible if the thing with the stateVersion is discussed.

I'm sorry but I won't rewrite this module. Also the better way would be to get a webserver-agnostic interface but I know it's gonna take a while until that's going to happen.

I would still like to get this merged though. The only issue left is what do do with the stateVersion because I don't want to break the system of unstable users. How should I handle that?
