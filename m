From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: add darwin support
Date: Thu, 27 Oct 2022 13:00:07 +0000
Message-ID: <197959.c1293491359@nixpkgs.nixlore.dev>
In-Reply-To: <197959@nixpkgs.nixlore.dev>
References: <197959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197959#issuecomment-1293491359
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like it's picking the CoreFoundation framework from 11.0, somehow, even though it's not included in the inputs, and 11.0 callPackage isn't... 🤔
