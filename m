From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Fix fsck with systemd 251.6 and later
Date: Tue, 15 Nov 2022 02:40:18 +0000
Message-ID: <201266.c1314682696@nixpkgs.nixlore.dev>
In-Reply-To: <201266@nixpkgs.nixlore.dev>
References: <201266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201266#issuecomment-1314682696
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh! Thanks!
I guess we ought to add nixosTests.fsck somewhere in a passthru test... LGTM but haven't tested

@ofborg build nixosTests.fsck
