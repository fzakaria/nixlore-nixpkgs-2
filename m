From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Sun, 18 Sep 2022 14:42:48 +0000
Message-ID: <191718.c1250323432@nixpkgs.nixlore.dev>
In-Reply-To: <191718@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#issuecomment-1250323432
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, but ofborg seems to indicate there's an evaluation issue?

Hmm, I guess ofborg doesn't like `trace`. I'll drop the commit adding the deprecation warnings until I find a cleaner way to do it.
