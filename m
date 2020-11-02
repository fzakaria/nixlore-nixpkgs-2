From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfdyndns: add apikeyFile option
Date: Mon, 02 Nov 2020 09:34:02 +0000
Message-ID: <102376.c720354258@nixpkgs.nixlore.dev>
In-Reply-To: <102376@nixpkgs.nixlore.dev>
References: <102376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102376#issuecomment-720354258
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing that it would break backwards compatibility I don't think we should do that yet.
Most of the other services where an option like this has been added also haven't removed or deprecated the non-file option yet as there's still some discussion about how this should be handled: #24288
