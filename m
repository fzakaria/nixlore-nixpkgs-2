From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver warning
Date: Thu, 15 Jul 2021 16:36:46 +0000
Message-ID: <130218.c880847098@nixpkgs.nixlore.dev>
In-Reply-To: <130218@nixpkgs.nixlore.dev>
References: <130218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130218#issuecomment-880847098
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relabeling it as enhancement as we do not seem to have any NixOS module for XScreenSaver and the package itself cannot set setuid on anything. (… and I do not use NixOS proper so it's unlikely I will create such a module from scratch; manually adding to the list of wrappers should work just fine, though)
