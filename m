From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Tue, 17 Jan 2023 02:37:28 +0000
Message-ID: <208023.c1384763525@nixpkgs.nixlore.dev>
In-Reply-To: <208023@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#issuecomment-1384763525
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I hadn't had time to work on this more, but it seems you're right and the relaxDeps hook doesn't work with how the dependencies are specified in this project. Your snippet has it building and the binary works as expected.

Result of `nixpkgs-review pr 208023` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python310Packages.unicurses
- python311Packages.unicurses
- tuifimanager
