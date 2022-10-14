From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: 0.10.1 -> 0.10.3
Date: Fri, 14 Oct 2022 16:29:42 +0000
Message-ID: <196002.c1279220392@nixpkgs.nixlore.dev>
In-Reply-To: <196002@nixpkgs.nixlore.dev>
References: <196002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196002#issuecomment-1279220392
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if the race condition in tests still holds so let's find out.

There's, of course, a chance that it could pass in OfBorg but fail in Hydra because of the flaky tests.

Based on upstream's CI status, though, let's give it a shot.
