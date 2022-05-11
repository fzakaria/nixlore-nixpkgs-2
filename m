From: "Cjen1" <Cjen1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JRE writes "Duplicate cpuset controllers detected." to stdout in a FHSUserEnv
Date: Wed, 11 May 2022 21:00:19 +0000
Message-ID: <163164.c1124290311@nixpkgs.nixlore.dev>
In-Reply-To: <163164@nixpkgs.nixlore.dev>
References: <163164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163164#issuecomment-1124290311
X-GitHub-Login: Cjen1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raboof The underlying problem I believe is the duplicate cpuset error, which I couldn't work out how to debug...

Its annoying that java logs the error to stdout (borking anything that communicates over stdout), but that is fixable in most cases by adding the relevant flags (in others it becomes... inconvenient, see gradle and various language servers).
