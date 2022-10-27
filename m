From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dbus-next: Ignore tcp_connection_with_forwarding test
Date: Thu, 27 Oct 2022 19:16:09 +0000
Message-ID: <197968.r1158923855@nixpkgs.nixlore.dev>
In-Reply-To: <197968@nixpkgs.nixlore.dev>
References: <197968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197968#pullrequestreview-1158923855
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I don't expect `# test_peer_interface hits a timeout` to change, I would make the least invasive change now and just revert it later.
