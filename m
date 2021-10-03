From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make setgid wrappers root-owned
Date: Sun, 03 Oct 2021 12:50:50 +0000
Message-ID: <140359.c932944972@nixpkgs.nixlore.dev>
In-Reply-To: <140359@nixpkgs.nixlore.dev>
References: <140359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140359#issuecomment-932944972
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 This sounds like a bad idea since people might want to explicitly run setgid wrappers as this user. To make them happy we'd have to have a way to disable this assertion, causing more confusion.
