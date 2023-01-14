From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: update sandboxing options
Date: Sat, 14 Jan 2023 15:53:14 +0000
Message-ID: <208751.c1382827842@nixpkgs.nixlore.dev>
In-Reply-To: <208751@nixpkgs.nixlore.dev>
References: <208751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208751#issuecomment-1382827842
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I had completely forgot PTP clock support when I merged this; I also rely on it but my NixOS image that uses it is vastly older. So I also need this to be fixed, sorry about that @gkleen. We can probably whip up a NixOS test to catch this in the future, as well.
