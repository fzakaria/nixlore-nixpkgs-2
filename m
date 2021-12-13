From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 0.6.0 -> 0.6.1
Date: Mon, 13 Dec 2021 09:54:40 +0000
Message-ID: <150514.c992291838@nixpkgs.nixlore.dev>
In-Reply-To: <150514@nixpkgs.nixlore.dev>
References: <150514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150514#issuecomment-992291838
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes sure, added the passthru.

Thanks!
It looks like it didn't test it though, perhaps we need to add nixosTests to the file's inputs? I'm not sure why it didn't throw an error instead of not doing anything so not sure if it's required, but I don't have other ideas why it wouldn't run.
