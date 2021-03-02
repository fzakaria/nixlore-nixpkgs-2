From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCSX2 GUI functions poorly on Sway
Date: Tue, 02 Mar 2021 15:50:37 +0000
Message-ID: <104850.c789007610@nixpkgs.nixlore.dev>
In-Reply-To: <104850@nixpkgs.nixlore.dev>
References: <104850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104850#issuecomment-789007610
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think making the 32bit version the default and having users override it if they want the 64bit version would be the best solution.

With that approach we would be shipping a working package by default and don't need to deal with deprecating a config option or package later. Having a working package in nixpkgs is more important than having it be 64bit.

Thoughts? @hrdinka @GovanifY
