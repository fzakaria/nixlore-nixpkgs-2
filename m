From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add prompt to shell_interact()
Date: Thu, 13 Jan 2022 09:32:15 +0000
Message-ID: <154804.c1011955653@nixpkgs.nixlore.dev>
In-Reply-To: <154804@nixpkgs.nixlore.dev>
References: <154804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154804#issuecomment-1011955653
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't find any tests which run this code (afaik this is only used for interactive login into the testvm, so humans need to test it).
This should add a prompt to the shell_interact() login so it looks more like something to interact with.
