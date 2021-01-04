From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: Support secure config file
Date: Mon, 04 Jan 2021 12:37:14 +0000
Message-ID: <107323.c753951482@nixpkgs.nixlore.dev>
In-Reply-To: <107323@nixpkgs.nixlore.dev>
References: <107323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107323#issuecomment-753951482
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a step backwards. The sysadmin now needs to choose between security vs the benefits of NixOS.

There are a number of modules which take config files and replace dummy text with real passwords in a secure way in the `systemd` `preStart` script and this seems like it would be a good fit here too. I suggest letting the sysadmin have the best of both worlds here.
