From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: Split out "bin" and "man" outputs
Date: Sun, 24 Jan 2021 04:07:03 +0000
Message-ID: <97070.c766287943@nixpkgs.nixlore.dev>
In-Reply-To: <97070@nixpkgs.nixlore.dev>
References: <97070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97070#issuecomment-766287943
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on what you said, and upstream confirmed, I made bin the default output. :)

It doesn't look like it in the usage in Nix because `dev` is used by default regardless of what is first, and `getBin` gracefully falls back on `out`.
