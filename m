From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 90: graylog-3.3.2: 1 advisory [8.1]
Date: Tue, 28 Jul 2020 09:40:13 +0000
Message-ID: <94001.c664926993@nixpkgs.nixlore.dev>
In-Reply-To: <94001@nixpkgs.nixlore.dev>
References: <94001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94001#issuecomment-664926993
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could probably publish a warning in (at least) the 20.03 manual and discourse

👍 

> If we can detect such a misconfigurations with some heuristics in the module, we should probably throw a warning.

The configuration is stored in the MongoDB. We would need to query the config, analyze it and then decide whether to warn or not.
Does not sound like a feasible thing to do :( 

> We can also unconditionally throw a warning on 20.03 that people should check their graylog.

I am undecided on this one. I am not a fan of spamming every GL user with a warning when probably only a small subset uses the LDAP integration at all.
