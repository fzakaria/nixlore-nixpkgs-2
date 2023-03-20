From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phoronix-test-suite: the test did not produce a result
Date: Mon, 20 Mar 2023 20:51:47 +0000
Message-ID: <221910.c1476918095@nixpkgs.nixlore.dev>
In-Reply-To: <221910@nixpkgs.nixlore.dev>
References: <221910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221910#issuecomment-1476918095
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak: Thanks for the info! But I'm afraid `nix-shell` won't work here, as it creates sub-shells, whereas upstream probably assumes "installing the packages" makes them available also for parent processes.
