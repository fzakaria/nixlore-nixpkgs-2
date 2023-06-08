From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Thu, 08 Jun 2023 08:29:14 +0000
Message-ID: <235024.r1469283945@nixpkgs.nixlore.dev>
In-Reply-To: <235024@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#pullrequestreview-1469283945
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the comments I'd like to see a `nixpkgs-review` result to see if this would cause unrelated rebuilds due to `jsoncpp`/`libevent` package changes. It shouldn't because the changes are all gated by parameters but its best to check.
