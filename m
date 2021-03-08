From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccache: add dist-server build
Date: Mon, 08 Mar 2021 07:02:20 +0000
Message-ID: <115320.c792522491@nixpkgs.nixlore.dev>
In-Reply-To: <115320@nixpkgs.nixlore.dev>
References: <115320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115320#issuecomment-792522491
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 115320` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

Seems like this is only supported on x86_64-linux anyway: https://github.com/mozilla/sccache/blob/b3f4727eda81c45b0632d036395af85429c4774b/src/bin/sccache-dist/main.rs#L70

I have added a commit to update `platforms`.
