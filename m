From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmce: 21.0.0 -> 21.2.0
Date: Thu, 22 Apr 2021 15:39:44 +0000
Message-ID: <120072.c824951831@nixpkgs.nixlore.dev>
In-Reply-To: <120072@nixpkgs.nixlore.dev>
References: <120072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120072#issuecomment-824951831
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 now it's failling because it tries to download the wrong version, is there any way to throw an exception or force fail if the platform is X since I already included `broken = (stdenv.isDarwin && javaVersion == "8");` ?
