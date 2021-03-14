From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio-filemanager: init at 0.9.10
Date: Sun, 14 Mar 2021 09:03:28 +0000
Message-ID: <116259.c798872626@nixpkgs.nixlore.dev>
In-Reply-To: <116259@nixpkgs.nixlore.dev>
References: <116259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116259#issuecomment-798872626
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Does this work on macOS?

I doubt it, since libhandy only works on Linux. But once all dependencies are available for macOS, I don't see why this wouldn't work on macOS. I'll set `meta.platforms` anyway.
