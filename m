From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsniff: unbreak the build
Date: Wed, 06 Jan 2021 18:58:06 +0000
Message-ID: <108591.c755519289@nixpkgs.nixlore.dev>
In-Reply-To: <108591@nixpkgs.nixlore.dev>
References: <108591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108591#issuecomment-755519289
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using -O1 disables fortify so I'd rather build with an older gcc. Does overriding stdenv with gcc9Stdenv work?
