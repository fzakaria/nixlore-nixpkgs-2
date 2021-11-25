From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme-selfsigned-ca.service fails
Date: Thu, 25 Nov 2021 11:45:53 +0000
Message-ID: <147348.c979135655@nixpkgs.nixlore.dev>
In-Reply-To: <147348@nixpkgs.nixlore.dev>
References: <147348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147348#issuecomment-979135655
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for running that test + the logs. It's super weird, it does indeed look like start-limit-hit is being triggered despite systemd clearly skipping based on the condition. I'm going to update my system later and try this myself. What is your `nixos-version`?
