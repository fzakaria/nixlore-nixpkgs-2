From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.25.2+k3s1 -> 1.25.3+k3s1
Date: Fri, 28 Oct 2022 14:59:35 +0000
Message-ID: <197871.c1295105421@nixpkgs.nixlore.dev>
In-Reply-To: <197871@nixpkgs.nixlore.dev>
References: <197871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197871#issuecomment-1295105421
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release is particularly important to fix `metrics-server` (port issue):
> The embedded metrics-server version has been bumped to v0.6.1 https://github.com/k3s-io/k3s/pull/6151

Maybe a test for metrics-server should be added.
