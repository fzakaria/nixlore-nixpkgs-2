From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.minio: init at 1.2.0
Date: Mon, 03 Jan 2022 10:18:32 +0000
Message-ID: <153296.c1003992929@nixpkgs.nixlore.dev>
In-Reply-To: <153296@nixpkgs.nixlore.dev>
References: <153296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153296#issuecomment-1003992929
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have more details on the Darwin failure

Caused by the darwin LLVM 11 bump from the most recent staging cycle, it has broken a few other darwin packages: https://github.com/NixOS/nixpkgs/commit/775f5098c7b17806aad449d30307c273d67fe127.
