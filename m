From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tracy: fix build on macos (fixes #223469)
Date: Thu, 30 Mar 2023 13:47:12 +0000
Message-ID: <223835.c1490336539@nixpkgs.nixlore.dev>
In-Reply-To: <223835@nixpkgs.nixlore.dev>
References: <223835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223835#issuecomment-1490336539
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do something like `lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11"`.
