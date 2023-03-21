From: "vaci" <vaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aeron: init at 1.40.0
Date: Tue, 21 Mar 2023 10:49:07 +0000
Message-ID: <191663.c1477621453@nixpkgs.nixlore.dev>
In-Reply-To: <191663@nixpkgs.nixlore.dev>
References: <191663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191663#issuecomment-1477621453
X-GitHub-Login: vaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you tell us how to test this PR? I am unfamiliar with this server/IPC protocol, and I don't know of any program that uses it.

What would be the approach for testing, say, kafka, which is a fairly similar service? There are test binaries in the upstream distribution, is it worth invoking those in the check phase, or just running "prog --version" to ensure that the binaries are complete and valid?
