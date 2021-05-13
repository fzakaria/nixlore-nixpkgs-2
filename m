From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/dendrite: init
Date: Thu, 13 May 2021 17:28:59 +0000
Message-ID: <121777.c840712234@nixpkgs.nixlore.dev>
In-Reply-To: <121777@nixpkgs.nixlore.dev>
References: <121777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121777#issuecomment-840712234
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of the hardening PR, I'm also going to change the tlsCert/key as we discussed previously using systemd credentials. I just wanted to get the test infrastructure in as I had to fix a lot of things (both upstream, and in the matrix-nio dependency chain). I don't see the harm in having a dedicated PR that enables the test, which I can then expand on when I add tests re: the tls issue.
