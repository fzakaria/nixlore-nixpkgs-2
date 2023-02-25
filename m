From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/systemd-shutdown: ensure systemd-initrd variant actually enables it
Date: Sat, 25 Feb 2023 18:02:25 +0000
Message-ID: <217942.c1445171036@nixpkgs.nixlore.dev>
In-Reply-To: <217942@nixpkgs.nixlore.dev>
References: <217942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217942#issuecomment-1445171036
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this regressed in 69d804751678ca42175203252251cd74ff362812 by accident (cc @ElvishJerricco ) - before that line was included.
