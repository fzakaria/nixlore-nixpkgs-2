From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-loki: 1.6.1 -> 2.0.0
Date: Sat, 31 Oct 2020 16:27:37 +0000
Message-ID: <101986.c719956352@nixpkgs.nixlore.dev>
In-Reply-To: <101986@nixpkgs.nixlore.dev>
References: <101986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101986#issuecomment-719956352
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Anyway how should I handle sandbox fails on Darwin?

IMHO it's okay if a test fails wanting networking with loopback on darwin, because it's the only networking allowed within a sandboxed build.
Personally, I don't want to add `__darwinAllowLocalNetworking = true;` because it doesn't seem to be documented anywhere.
