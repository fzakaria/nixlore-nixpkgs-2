From: "zuzuleinen" <zuzuleinen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bob: init at 0.5.3
Date: Mon, 05 Sep 2022 17:44:59 +0000
Message-ID: <189832.c1237341173@nixpkgs.nixlore.dev>
In-Reply-To: <189832@nixpkgs.nixlore.dev>
References: <189832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189832#issuecomment-1237341173
X-GitHub-Login: zuzuleinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is an output binary called `tui`, apart from `bob`. It does not seem to do anything when called. If it is not required for the main package you can omit it, for example using the `subPackages` variable.

Updated the `excludedPackages` and now it looks like tui binary is no longer created.
