From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php --ini has unexpected output when built with xml extension
Date: Sun, 14 Jun 2020 10:03:32 +0000
Message-ID: <89913.c643744978@nixpkgs.nixlore.dev>
In-Reply-To: <89913@nixpkgs.nixlore.dev>
References: <89913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89913#issuecomment-643744978
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have two problems to compile without XML:
- pearSupport requires XML

And even if we were to ditch pearSupport by default (who uses that?), we ran into:
- It seems like mysql, but worse, needs patching, and not sure how much or little patching.
