From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Glaxnimate: init at 0.5.1
Date: Sun, 08 Jan 2023 11:48:54 +0000
Message-ID: <209669.c1374816156@nixpkgs.nixlore.dev>
In-Reply-To: <209669@nixpkgs.nixlore.dev>
References: <209669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209669#issuecomment-1374816156
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some simple ideas for an integration test in `nixos/tests`:

* Check the output of `${glaxnimate}/bin/glaxnimate --version`
* Start `glaxnimate` and then use `machine.wait_for_window` and `machine.wait_for_text` to ensure the main window comes up
