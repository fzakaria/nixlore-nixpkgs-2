From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Sat, 15 Jan 2022 09:15:55 +0000
Message-ID: <152626.c1013649077@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1013649077
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to help, but I still don't understand what actually the build error in 21.2 _is_. I mean, I don't understand which of the many messages of the Makefile points to the error. At first I thought it's all the `Warning: 'bazel' not found (`brew install bazelisk` for macs)` and `bash: line 1: git: command not found`, but those occur in successful builds (e.g. 20.2) as well.
