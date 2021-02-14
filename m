From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eiskaltdcpp: 2.2.10 -> 2.4.1
Date: Sun, 14 Feb 2021 12:45:01 +0000
Message-ID: <112555.c778772843@nixpkgs.nixlore.dev>
In-Reply-To: <112555@nixpkgs.nixlore.dev>
References: <112555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112555#issuecomment-778772843
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `eiskaltdcpp-cli-xmlrpc` utility is a perl script, so `perl` should be added to `buildInputs` and the outputs processed with `patchShebangs`.
