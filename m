From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.protobuf: disable broken pythonImportsCheck
Date: Tue, 01 Feb 2022 21:36:17 +0000
Message-ID: <157753.c1027311133@nixpkgs.nixlore.dev>
In-Reply-To: <157753@nixpkgs.nixlore.dev>
References: <157753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157753#issuecomment-1027311133
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assumption is that the native extensions are only installed in `$out`, so unless PYTHONPATH is set, it's not going to be aware of them.
