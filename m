From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: add missing setuptools dependency
Date: Sat, 26 Aug 2023 18:41:58 +0000
Message-ID: <251648.c1694469763@nixpkgs.nixlore.dev>
In-Reply-To: <251648@nixpkgs.nixlore.dev>
References: <251648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251648#issuecomment-1694469763
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a closer look at the error, and I don't think it's broken. This program takes in an argument `--config` that specifies a configuration directory, and from inspecting its source it expects it to be writable. It looks like the bazarr module does set this configuration directory properly.
