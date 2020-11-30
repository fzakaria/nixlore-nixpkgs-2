From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/cloud-init: fix the erroring out
Date: Mon, 30 Nov 2020 23:23:17 +0000
Message-ID: <105469.c736115181@nixpkgs.nixlore.dev>
In-Reply-To: <105469@nixpkgs.nixlore.dev>
References: <105469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105469#issuecomment-736115181
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo apparently it's not flaky anymore, after I slapped a time.sleep in a place that felt right after some inspection. Tested at least 10 times in a row. Maybe around a 100 times, but my terminal window magically closed, trashing all the test results with it - but I saw it happening.
