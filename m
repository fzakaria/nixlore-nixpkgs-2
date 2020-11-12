From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] glibc: 2.31 -> 2.31-somethingIKnowNotWhatYet [20.09]
Date: Thu, 12 Nov 2020 15:00:15 +0000
Message-ID: <103539.c726131198@nixpkgs.nixlore.dev>
In-Reply-To: <103539@nixpkgs.nixlore.dev>
References: <103539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103539#issuecomment-726131198
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, in fact I had to fix ~40 packages during the update to 2.32 (and there were a few more broken). Also I think it's a bad idea to replace such a core component of the OS in a stable release (that is known to have breaking changes in minor releases like the removal of `sunrpc` support in 2.32 btw), instead we usually applied the relevant patches in the past IIRC.

cc @vcunat
