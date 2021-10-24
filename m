From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.16-12235-a4f4b81e6 -> 0.0.19-12975-37383f421
Date: Sun, 24 Oct 2021 12:30:04 +0000
Message-ID: <141296.c950316754@nixpkgs.nixlore.dev>
In-Reply-To: <141296@nixpkgs.nixlore.dev>
References: <141296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141296#issuecomment-950316754
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this again:
* Bumped version to `0.0.18-12943-e51656e07` (instead of `0.0.18-12878-479150b21`)
* Added an update script
* De-vendored flatbuffers

I also had to add a configure flag to wolfssl to enable a feature rpcs3 needs.
