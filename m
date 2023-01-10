From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Glaxnimate: init at 0.5.1
Date: Tue, 10 Jan 2023 02:26:05 +0000
Message-ID: <209669.c1376637837@nixpkgs.nixlore.dev>
In-Reply-To: <209669@nixpkgs.nixlore.dev>
References: <209669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209669#issuecomment-1376637837
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird, all the CI checks were green. Aren't the tests run automatically?

@turion Normally, yes. But in this case, the commit message is wrong (should be lowercase to match the attr name, which is how OfBorg knows what to build automatically), so no. I'm admittedly not sure if it builds if more commits are added on top of that that *don't* include that name, though.
