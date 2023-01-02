From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.0.5 -> 7.0.7
Date: Mon, 02 Jan 2023 13:52:06 +0000
Message-ID: <208609.c1368964530@nixpkgs.nixlore.dev>
In-Reply-To: <208609@nixpkgs.nixlore.dev>
References: <208609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208609#issuecomment-1368964530
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reminds me we should probably disable the tests for `stdenv.hostPlatform.isStatic` because _I've_ never got them to pass.
