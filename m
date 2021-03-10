From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial-builders: rework runCommand' into runCommandWith && expose
Date: Wed, 10 Mar 2021 15:49:09 +0000
Message-ID: <114694.r608868583@nixpkgs.nixlore.dev>
In-Reply-To: <114694@nixpkgs.nixlore.dev>
References: <114694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114694#pullrequestreview-608868583
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I’d say this is the point where we should introduce a generic version that takes an attrset of these options, instead of creating a matrix of everything.

`runCommandWith { stdenv = … }` …
