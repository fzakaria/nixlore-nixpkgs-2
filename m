From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-01-05
Date: Sun, 08 Jan 2023 23:36:16 +0000
Message-ID: <209180.c1374960550@nixpkgs.nixlore.dev>
In-Reply-To: <209180@nixpkgs.nixlore.dev>
References: <209180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209180#issuecomment-1374960550
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vcunat The `dejagnu` failure is even reproducible on master on my machine (aarch64-darwin, macOS 13.1). Not sure if temporarily disabling the tests is a good idea.

It seems that the sandbox actually fixes the issue. At least for me, building with the sandbox disabled causes it to fail, while building with the sandbox enabled makes it work fine.
