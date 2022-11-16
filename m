From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Fix systemd stage 1 after #201266
Date: Wed, 16 Nov 2022 15:59:27 +0000
Message-ID: <201396.c1317247573@nixpkgs.nixlore.dev>
In-Reply-To: <201396@nixpkgs.nixlore.dev>
References: <201396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201396#issuecomment-1317247573
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead, we should go through all the nixos/modules/tasks/filesystems/ and add the all the necessary binaries explicitly, as they currently do for extraUtils. But that would be a notably larger PR in need of significantly more testing. This fix preserves https://github.com/NixOS/nixpkgs/pull/201266 and fixes systemd stage 1 with the minimal change.

@ElvishJerricco can you open an issue for this, or add a FUTUREWORK into the changes here, so we don't forget about it?
