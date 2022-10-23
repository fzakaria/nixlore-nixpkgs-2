From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: fix env vars not being passed verbatim in job wrappers
Date: Sun, 23 Oct 2022 14:30:46 +0000
Message-ID: <179899.r1152318580@nixpkgs.nixlore.dev>
In-Reply-To: <179899@nixpkgs.nixlore.dev>
References: <179899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179899#pullrequestreview-1152318580
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

this will definitely need a changelog entry, just in case anyone *does* rely on expansion for envs. escaping these does look like a good idea in general (can't think of anything that would *need* env vars to be expanded like this).
