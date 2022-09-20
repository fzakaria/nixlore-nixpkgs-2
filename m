From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Tue, 20 Sep 2022 09:29:36 +0000
Message-ID: <191718.c1252087711@nixpkgs.nixlore.dev>
In-Reply-To: <191718@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#issuecomment-1252087711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I guess ofborg doesn't like `trace`. I'll drop the commit adding the deprecation warnings until I find a cleaner way to do it.

Yes, which is a bit stupid. We probably need to hide it behind aliases but then it needs to be first completely removed from nixpkgs.
