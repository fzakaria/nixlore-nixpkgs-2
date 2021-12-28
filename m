From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realmd: init at 0.17.0
Date: Tue, 28 Dec 2021 00:25:21 +0000
Message-ID: <128464.c1001809678@nixpkgs.nixlore.dev>
In-Reply-To: <128464@nixpkgs.nixlore.dev>
References: <128464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128464#issuecomment-1001809678
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pkg itself builds just fine, but it's pretty useless without the whole service, so it all comes down to being made useful through a corresponding module which configures + enables the service.

Haven't gotten around to take care of this yet, feel free to pick up where I left off…
