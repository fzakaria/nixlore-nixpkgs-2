From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pulseaudio: remove broken support for 32bit on 64bit systems
Date: Tue, 01 Feb 2022 03:18:07 +0000
Message-ID: <157352.c1026440686@nixpkgs.nixlore.dev>
In-Reply-To: <157352@nixpkgs.nixlore.dev>
References: <157352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157352#issuecomment-1026440686
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that it's not clear what alternative to suggest to users who currently rely on the 32bit support, I think the best thing is to fix what's currently broken, and leave the deprecation/removal of 32bit support to someone knowledgeable enough to compose appropriate deprecation warnings (including suggested config changes for affected users).

So I've created an alternative PR that confines itself to fixing what's currently broken: #157631
