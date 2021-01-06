From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Wed, 06 Jan 2021 14:20:56 +0000
Message-ID: <108032.c755325789@nixpkgs.nixlore.dev>
In-Reply-To: <108032@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#issuecomment-755325789
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the stuff might also simply end up in libsystemd and friends, which would be used on Non-NixOS as well where we cannot rely on special directories to be set up. And environment variables will most easily lead to crashes for people that try to mix different glibc versions i.e. by having unstable executables on stable.
