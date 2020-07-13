From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Mon, 13 Jul 2020 16:32:19 +0000
Message-ID: <93073.r447413326@nixpkgs.nixlore.dev>
In-Reply-To: <93073@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#pullrequestreview-447413326
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least kresd and colord could also be updated to make use of the new option, instead of using `environment.etc` by themselves.
