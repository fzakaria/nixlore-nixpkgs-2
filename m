From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2021.2.3 -> 2021.3.0
Date: Wed, 03 Mar 2021 23:22:44 +0000
Message-ID: <115016.c790145489@nixpkgs.nixlore.dev>
In-Reply-To: <115016@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016#issuecomment-790145489
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might not want all users of the Home Assistant package to have to test so many components. Maybe we can create a new package called `home-assistantWithTests` which sets `doCheck = true` and tests as much as possible -- so that maintainers notice when something breaks.
