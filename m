From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt-glib: fix cross
Date: Fri, 27 Jan 2023 19:21:04 +0000
Message-ID: <212661.c1406971252@nixpkgs.nixlore.dev>
In-Reply-To: <212661@nixpkgs.nixlore.dev>
References: <212661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212661#issuecomment-1406971252
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to do `docs ? stdenv.hostPlatform == stdenv.buildPlatform` and `introspection ? stdenv.hostPlatform == stdenv.buildPlatform` and use those, but it doesn't matter too much.
