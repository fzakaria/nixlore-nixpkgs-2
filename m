From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-23.05] nixos/test-driver: add `timeout` option for `wait_for_console_text`; nixos/tests/systemd-initrd-vconsole: fix test and improve reliability
Date: Fri, 16 Jun 2023 13:09:25 +0000
Message-ID: <237963.c1594653094@nixpkgs.nixlore.dev>
In-Reply-To: <237963@nixpkgs.nixlore.dev>
References: <237963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237963#issuecomment-1594653094
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92, the vconsole test should still just timeout on this PR since this just backports timeout param to wait_for_console_text, but not the vconsole test fix

I'll try to just push those commits too in a bit and rename this PR, though, to avoid confusion
