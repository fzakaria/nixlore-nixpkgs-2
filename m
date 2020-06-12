From: "kaliumxyz" <kaliumxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micropro: init at 0.4
Date: Fri, 12 Jun 2020 07:15:57 +0000
Message-ID: <89689.c643110689@nixpkgs.nixlore.dev>
In-Reply-To: <89689@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689#issuecomment-643110689
X-GitHub-Login: kaliumxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Why both? Wouldn't just stable be good enough?
The unstable variant has support for newer firmware (though not for the minipro I use), and some fixes

>That's probably not a very good idea, because of #8567 (Also, pretty sure fetchFromGitLab has a similar flag). [...]
The `.git` is for version information, its not required but its part of the tool, I could not find a similar flag on `fetchFromGitLab`, seeing that its only used for version information and not part of the output, it should not lead to issues with the build being nondeterministic. I just realized that the build output includes a timestamp in the version, which should probably be patched out (let me do that quickly).

>forgot to push
pushed now c:
