From: "mnuccioarpae" <mnuccioarpae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix subversionClient hang on https connect
Date: Wed, 28 Sep 2022 13:41:02 +0000
Message-ID: <192998.c1260934106@nixpkgs.nixlore.dev>
In-Reply-To: <192998@nixpkgs.nixlore.dev>
References: <192998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192998#issuecomment-1260934106
X-GitHub-Login: mnuccioarpae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since `subversion` already has `{ openssl = openssl_1_1; }`, I think this is a noop.

I thought this when I made the patch, but "git svn" was not working, so I submitted the pull request. But I was doing something wrong because I can no longer reproduce the problem today. The need to patch both subversion and serf confused me. I am new to nixpkgs, sorry.
