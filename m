From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/version: Warn about using the default of system.stateVersion
Date: Wed, 25 Aug 2021 15:00:44 +0000
Message-ID: <124261.c905583028@nixpkgs.nixlore.dev>
In-Reply-To: <124261@nixpkgs.nixlore.dev>
References: <124261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124261#issuecomment-905583028
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ for https://github.com/NixOS/ofborg#running-meta-checks-locally I get the warning logged but no non-zero exit code (which may mean nothing as ofborg maybe parses that output somehow).  I have no idea what that command does though so maybe that doesn't matter.

It eats all your RAM btw (~32 GB or so).

Edit: I'm pretty sure that's the offending command.
