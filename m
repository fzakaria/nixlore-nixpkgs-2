From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: small enhancements
Date: Sun, 11 Dec 2022 21:17:25 +0000
Message-ID: <204386.c1345658807@nixpkgs.nixlore.dev>
In-Reply-To: <204386@nixpkgs.nixlore.dev>
References: <204386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204386#issuecomment-1345658807
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or maybe just keep this in extraBackupArgs

This is what I intend to do, given that (a) it's mostly trivial to do (b) other backup services do not expose such an option, so it's not like people expect to be able to do that without knowing about the commandline option.

Semi-relatedly: I have a bunch of changes on top of this that I'm still appending to (featuring currently things like making `paths` and paths-from-script be able to coexist, providing restic wrappers for easier restoring; featuring in the future: support for mirroring backups being created to additional repositories using copy). I intend to keep making a new PR with everything ready that I have at the moment the previous PR is merged. Please let me know if you prefer me to do that in some other way.
