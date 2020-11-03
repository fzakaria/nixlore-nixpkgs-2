From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: set more defensive pemissions on sshd test key
Date: Tue, 03 Nov 2020 18:03:10 +0000
Message-ID: <99173.r522752110@nixpkgs.nixlore.dev>
In-Reply-To: <99173@nixpkgs.nixlore.dev>
References: <99173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99173#pullrequestreview-522752110
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems reasonable to me. Passing the test key is just a workaround for sshd being unhappy with finding no host keys at all. The mktemp dance is unfortunate but it's probably still better than generating a new throwaway key on each generation switch.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
