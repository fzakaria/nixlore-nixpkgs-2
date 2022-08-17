From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/endlessh-go: add module
Date: Wed, 17 Aug 2022 19:47:20 +0000
Message-ID: <187026.c1218424004@nixpkgs.nixlore.dev>
In-Reply-To: <187026@nixpkgs.nixlore.dev>
References: <187026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187026#issuecomment-1218424004
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not exactly sure how to properly implement a test here. This is an SSH tarpit, so failing a test (timeouting) by trying to connect to it would be considered a pass?
