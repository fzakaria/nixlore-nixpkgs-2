From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: fix non-deterministic fail of test-collection
Date: Sat, 18 Mar 2023 11:54:49 +0000
Message-ID: <215584.c1474827106@nixpkgs.nixlore.dev>
In-Reply-To: <215584@nixpkgs.nixlore.dev>
References: <215584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215584#issuecomment-1474827106
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default test timeout is 30 seconds, but in my case, the `test-collection` fails after 12.77 seconds. The comment in the linked issue has an example of it failing after only 2.74 seconds, so the issue is most likely unrelated to timeouts.
