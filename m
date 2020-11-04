From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coconut: init at 1.4.3
Date: Wed, 04 Nov 2020 06:35:37 +0000
Message-ID: <102675.c721540645@nixpkgs.nixlore.dev>
In-Reply-To: <102675@nixpkgs.nixlore.dev>
References: <102675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102675#issuecomment-721540645
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, changed to fetch from github instead of PyPI, though I am having an issue with the coconut test-suite where it doesn't find the 'coconut' binary it just built in some tests and some tests attempt to fetch external resources via git

E           AssertionError: Return code not as expected (128 != 0) in: ['git', 'clone', 'https://github.com/evhub/pyston.git']
E           AssertionError: Return code not as expected (128 != 0) in: ['git', 'clone', 'https://github.com/evhub/pyprover.git']
E           AssertionError: Return code not as expected (128 != 0) in: ['git', 'clone', 'https://github.com/evhub/coconut-prelude']
