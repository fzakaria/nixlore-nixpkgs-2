From: "revuwa" <revuwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hybrid-bar: init at 0.4.9
Date: Fri, 11 Nov 2022 08:10:25 +0000
Message-ID: <200208.c1311367191@nixpkgs.nixlore.dev>
In-Reply-To: <200208@nixpkgs.nixlore.dev>
References: <200208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200208#issuecomment-1311367191
X-GitHub-Login: revuwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't say if this helps, but I tried:

- git clone https://github.com/NixOS/nixpkgs.git && cd nixpkgs
- nixpkgs-review pr 200208
- ./results/hybrid-bar/bin/hybrid-bar

and the application works as expected. It needs config files to run under: `/home/{username}/.config/HybridBar/`
For this I took the examples from here: https://github.com/vars1ty/HybridBar/tree/main/examples
