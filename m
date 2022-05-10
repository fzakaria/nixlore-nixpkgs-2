From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JRE writes "Duplicate cpuset controllers detected." to stdout in a FHSUserEnv
Date: Tue, 10 May 2022 17:22:02 +0000
Message-ID: <163164.c1122668841@nixpkgs.nixlore.dev>
In-Reply-To: <163164@nixpkgs.nixlore.dev>
References: <163164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163164#issuecomment-1122668841
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this background I'm OK to close this issue: upstream is unlikely to change the behavior, I don't think we should deviate too much from upstream, and now we know what parameters to add downstream if we want to avoid this output. Feel free to reopen, but I personally no longer think a change in nixpkgs is desirable.
