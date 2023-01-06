From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: enable sandboxing options
Date: Fri, 06 Jan 2023 10:48:13 +0000
Message-ID: <208780.r1238673041@nixpkgs.nixlore.dev>
In-Reply-To: <208780@nixpkgs.nixlore.dev>
References: <208780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208780#pullrequestreview-1238673041
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might break the setup of people using `networking.dhcpcd.runHook`. I don't think we should go ahead with this without at least an entry in the release notes and an option to disable hardening.
