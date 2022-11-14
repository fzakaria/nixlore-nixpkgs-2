From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php80.packages.php-parallel-lint: Fix build
Date: Mon, 14 Nov 2022 20:51:40 +0000
Message-ID: <201072.c1314363714@nixpkgs.nixlore.dev>
In-Reply-To: <201072@nixpkgs.nixlore.dev>
References: <201072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201072#issuecomment-1314363714
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would work but we probably do not want to maintain that indefinitely. Alternative might be [disabling the stub generation](https://github.com/box-project/box/blob/master/doc/configuration.md#stub).
