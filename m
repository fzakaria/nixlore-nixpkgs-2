From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: Disable the XOAUTH2 support by default as it caused regressions
Date: Sun, 18 Jun 2023 17:16:02 +0000
Message-ID: <235959.c1596213471@nixpkgs.nixlore.dev>
In-Reply-To: <235959@nixpkgs.nixlore.dev>
References: <235959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235959#issuecomment-1596213471
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's what confuses me. I just re-read the last two patches and it seems as harmless as it could be. I also haven't touched my mailserver setup or mbsync setup for a while and the only culprit I could think of was the `isync` package. I do have access to logs so I'll try to check. Welp, probably some other issue.
