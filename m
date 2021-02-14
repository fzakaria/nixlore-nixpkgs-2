From: "robbert-vdh" <robbert-vdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: yabridge/yabridgectl
Date: Sun, 14 Feb 2021 18:23:28 +0000
Message-ID: <108791.c778818774@nixpkgs.nixlore.dev>
In-Reply-To: <108791@nixpkgs.nixlore.dev>
References: <108791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108791#issuecomment-778818774
X-GitHub-Login: robbert-vdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh I can't think of from the top of my head what would be throwing such an exception. That message printed after `Error while initializing Wine VST host:` comes from a try-catch around the entire plugin startup that catches and prints any `std::exception`. Windows (and thus Wine, because it has to be compatible haha) has a path name limit of 255 characters, but none of those paths sound like they should come close to that.
