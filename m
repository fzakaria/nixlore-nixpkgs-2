From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable static PIE
Date: Sat, 22 May 2021 12:23:58 +0000
Message-ID: <122586.c846400891@nixpkgs.nixlore.dev>
In-Reply-To: <122586@nixpkgs.nixlore.dev>
References: <122586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122586#issuecomment-846400891
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also looking into static-pie right now. It should be possible: #123989

@Mic92 In general yes, but GHC can't produce this kind of executables, yet.

> We've been debating adding some sort of pkgsStatic.haskellPackages.FOO job to make sure that statically linking Haskell executables works at least somewhat. Would you be willing to be added as a maintainer for a job like this?

@cdepillabout I can't guarantee I'll be able to fix issues in a timely manner, but I'm trying to keep the static builds infrastructure working: I'm distributing static binaries for a couple of haskell programs I wrote, so whenever I make a new release I have to do this anyway. If this is ok for you then yes, you can add me as a maintainer.

@nh2 is also maintaining static builds, though I think their approach is to use `pkgsMusl` rather than `pkgsStatic` due to issues like TemplateHaskell.
