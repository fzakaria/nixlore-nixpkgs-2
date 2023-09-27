From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfdyndns: 0.0.4 -> 0.2.0
Date: Wed, 27 Sep 2023 13:03:17 +0000
Message-ID: <253732.c1737359179@nixpkgs.nixlore.dev>
In-Reply-To: <253732@nixpkgs.nixlore.dev>
References: <253732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253732#issuecomment-1737359179
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also just posting here as a question.
I was thinking that maybe in the future, the module needs to be changed a bit so as to enable several domains. Right now a token is only available per domain. We should potentially have a config where several tokens can be provided (probably each spinning an instance of cfdyndns).
