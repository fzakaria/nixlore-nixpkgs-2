From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: init at 0.3.1
Date: Sun, 23 Jul 2023 02:18:51 +0000
Message-ID: <234672.c1646725159@nixpkgs.nixlore.dev>
In-Reply-To: <234672@nixpkgs.nixlore.dev>
References: <234672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234672#issuecomment-1646725159
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sinavir thanks for coming by !

Around disabling tests.
I build the package originally and got 2 failures in the tests for smtp. Then after disabling those, i got 17/34 failures for smtp again, all related to the missing resolve.conf .
I dont have access to a powerful machine at the moment, so i gave up after that. If you have time and are willing to find which tests need to be disabled, id be happy to add them to this PR. (I can make a commit based on a suggestion and squash them to retain attribution)
