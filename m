From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ephemeral rootfs setup: root user doesn't get password set
Date: Sun, 08 Jan 2023 07:54:32 +0000
Message-ID: <208766.c1374747320@nixpkgs.nixlore.dev>
In-Reply-To: <208766@nixpkgs.nixlore.dev>
References: <208766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208766#issuecomment-1374747320
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for that. But why also change the shadow.nix file?

If you study the changes more closely, you'll notice the only change was to the testing system. A test was added, to ensure this kind of usecase behaves appropriately.
