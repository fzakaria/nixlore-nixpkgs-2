From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: enable sandboxing options
Date: Tue, 08 Oct 2024 09:55:55 +0000
Message-ID: <208780.c2399398579@nixpkgs.nixlore.dev>
In-Reply-To: <208780@nixpkgs.nixlore.dev>
References: <208780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208780#issuecomment-2399398579
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/pull/208780#pullrequestreview-1238673041, slightly highlighted:

> This might break the setup of people using `networking.dhcpcd.runHook`. I don't think we should go ahead with this without at least an entry in the release notes <ins>and an option to disable hardening</ins>.

This is still missing said option, as well as a mention of it in the release notes.
