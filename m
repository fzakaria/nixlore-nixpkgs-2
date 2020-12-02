From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBootstrapTools: set schedulingPriority
Date: Wed, 02 Dec 2020 20:00:17 +0000
Message-ID: <105699.c737462102@nixpkgs.nixlore.dev>
In-Reply-To: <105699@nixpkgs.nixlore.dev>
References: <105699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105699#issuecomment-737462102
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I must admit I don't understand how this should work. I believe any channel won't advance until all builds in the corresponding evaluation finish (and the special subset succeeds).

This is for aarch64, and there is only these two jobs in the channel for them. Thus, if within the jobset and arch, these two gets put to the front, the channel should advance quicker.
