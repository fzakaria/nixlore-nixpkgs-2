From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: 2.14.1 -> 2.15.0
Date: Thu, 02 Nov 2023 14:13:35 +0000
Message-ID: <255029.c1790816902@nixpkgs.nixlore.dev>
In-Reply-To: <255029@nixpkgs.nixlore.dev>
References: <255029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255029#issuecomment-1790816902
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny you co-maintain this package, could you find the time to give this a review please?

- The bump would be nice to have in the upcoming NixOS release, at minimum it should fix an issue in Miriway where tabbing between windows can break.
- `mir` and thus `miriway` have been broken on master for more than a week, the patch we're fetching here will fix it. Having a *working* Mir at release time would be nice. :slightly_smiling_face:
- Realistically, I doubt that I can get the docs working again soon, so I don't expect any more changes for this PR - unless another Mir version releases.

@ofborg build miriway miriway.passthru.tests
