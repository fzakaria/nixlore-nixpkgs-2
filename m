From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Print commands as they are run on verbose flag
Date: Wed, 16 Mar 2022 10:50:03 +0000
Message-ID: <163346.c1068989083@nixpkgs.nixlore.dev>
In-Reply-To: <163346@nixpkgs.nixlore.dev>
References: <163346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163346#issuecomment-1068989083
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the messy force push, I removed `runCmd` from two places where it would only print the name of an internal function instead of a real command.
