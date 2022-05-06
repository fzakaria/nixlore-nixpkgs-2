From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] R 4.2.0
Date: Fri, 06 May 2022 00:56:31 +0000
Message-ID: <171597.c1119171789@nixpkgs.nixlore.dev>
In-Reply-To: <171597@nixpkgs.nixlore.dev>
References: <171597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171597#issuecomment-1119171789
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the update! Seems like updating the r-Rhdf5lib patch would help unbreak quite a few packages, but I don't know how relevant that is.

Took a look and fixed it in my branch (patch no longer needed). I'll hold off pushing here until we figure out the rJava thing to avoid tying up hydra with stalling builds again.
