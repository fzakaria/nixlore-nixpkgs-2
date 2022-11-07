From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bcc: 0.24.0 -> 0.25.0; bpftrace: 0.15.0 -> 0.16.0
Date: Mon, 07 Nov 2022 09:06:56 +0000
Message-ID: <189078.c1305299481@nixpkgs.nixlore.dev>
In-Reply-To: <189078@nixpkgs.nixlore.dev>
References: <189078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189078#issuecomment-1305299481
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yes, I'm the author of that PR ;) But I don't have any setup to test/have no idea how the hook should actually work...

From the "change default to libbpf_1" draft PR discussion it doesn't look like we'll be moving this forward before the 22.11 branch, so we've got a bit of time here to test this if you can/have time.
Otherwise I guess we can just merge this after the branching and trust the code change works.
