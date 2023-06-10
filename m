From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: make many outputs that contain zip files reproducible
Date: Sat, 10 Jun 2023 17:34:38 +0000
Message-ID: <236976.c1585747895@nixpkgs.nixlore.dev>
In-Reply-To: <236976@nixpkgs.nixlore.dev>
References: <236976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236976#issuecomment-1585747895
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tjni The [Reproducible Builds doc on archives](https://reproducible-builds.org/docs/archives/) is probably of interest (really all the docs there are a good read). In theory it’s always needed. There are probably some `tar` invocations that could use some fixing—the one here is just because it went along with the `zip` fix there.

It would indeed be nice to have some r13y wrappers for common things. It would be nice for them to be automatic so folks don’t have to think, but there are probably some negative implications there. Fortunately, at least, archives in outputs seem to be relatively uncommon.
