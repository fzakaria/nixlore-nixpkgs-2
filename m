From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.7.4 -> 2.7.5
Date: Tue, 16 May 2023 09:12:46 +0000
Message-ID: <232142.c1549293574@nixpkgs.nixlore.dev>
In-Reply-To: <232142@nixpkgs.nixlore.dev>
References: <232142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232142#issuecomment-1549293574
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests used to work before: https://github.com/NixOS/nixpkgs/pull/217000

x86_64-darwin doesn't build anymore: https://github.com/NixOS/nixpkgs/pull/232142/checks?check_run_id=13505205564

The aarch64-linux failure might be a flaky test, let's try again.

@ofborg test keepassxc
