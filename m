From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worldengine-cli: fix for recent numpy
Date: Sun, 01 Dec 2024 07:38:31 +0000
Message-ID: <251973.r2471328165@nixpkgs.nixlore.dev>
In-Reply-To: <251973@nixpkgs.nixlore.dev>
References: <251973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251973#pullrequestreview-2471328165
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You will also need to remove `meta.broken`, but even then the tests are still failing.
After setting `env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";`, there are other failures https://gist.github.com/FliegendeWurst/7428162b277d7ca1b9c373e291719e2f
