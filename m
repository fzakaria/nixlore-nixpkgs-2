From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Document wrapper script and show excludes file path
Date: Tue, 15 Jun 2021 02:27:43 +0000
Message-ID: <107938.c861121955@nixpkgs.nixlore.dev>
In-Reply-To: <107938@nixpkgs.nixlore.dev>
References: <107938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107938#issuecomment-861121955
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK thanks @dotlambda - rebased and squashed.

It's not unreasonable to have environment variables for every CLI option, and sometimes it's quite helpful. But most of the software we package does not work like this. Borgbackup has a handful of settings which can be controlled by env var - generally things that apply to every `borg` subcommand. Our purpose is to package the software and make it easy to configure and use, not to fix every upstream package.
