From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $shell conflicts with $SHELL under certain conditions: rename $shell in stdenv
Date: Sun, 14 Mar 2021 13:44:31 +0000
Message-ID: <114873.c798909120@nixpkgs.nixlore.dev>
In-Reply-To: <114873@nixpkgs.nixlore.dev>
References: <114873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114873#issuecomment-798909120
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaving a workaround for people bumping into the same issue: clean up the environment first before feeding it to ConfigParser avoids the issue.
