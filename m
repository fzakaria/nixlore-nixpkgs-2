From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildVimPlugin: don't set rtp attribute
Date: Sun, 02 Oct 2022 21:43:28 +0000
Message-ID: <193529.c1264739543@nixpkgs.nixlore.dev>
In-Reply-To: <193529@nixpkgs.nixlore.dev>
References: <193529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193529#issuecomment-1264739543
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like the warning about "rtp" is causing the issue so maybe we can just remove it and instead mention in the breaking changes in the release note ?
