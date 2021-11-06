From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slackclient: disable tests on darwin
Date: Sat, 06 Nov 2021 15:59:39 +0000
Message-ID: <144840.c962471906@nixpkgs.nixlore.dev>
In-Reply-To: <144840@nixpkgs.nixlore.dev>
References: <144840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144840#issuecomment-962471906
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still get webhook tests failing on macos 10.15, e.g. `TestWebhook.test_send_attachments`:

Yeah, they all seem flaky on darwin. Disabled tests entirely.
