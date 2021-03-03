From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isrcsubmit: init at 2.1.0
Date: Wed, 03 Mar 2021 15:33:29 +0000
Message-ID: <114971.c789801926@nixpkgs.nixlore.dev>
In-Reply-To: <114971@nixpkgs.nixlore.dev>
References: <114971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114971#issuecomment-789801926
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package failed to build and already failed to build on hydra master:

It seems that drutil is required on Darwin. I don't think I can do much more than marking the package as broken for Darwin.
