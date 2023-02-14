From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Tue, 14 Feb 2023 23:56:43 +0000
Message-ID: <176828.c1430547380@nixpkgs.nixlore.dev>
In-Reply-To: <176828@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#issuecomment-1430547380
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco Updated the assertion and also removed updated the test to use bootctl and also it takes a `systemdStage1` arg so you can test systemd initrd using the `tryEmptyPassphrase`
