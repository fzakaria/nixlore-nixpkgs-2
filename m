From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reach back to upstream on .pc file breakage from systemd/systemd#17009
Date: Mon, 08 Feb 2021 12:25:44 +0000
Message-ID: <106351.c775110419@nixpkgs.nixlore.dev>
In-Reply-To: <106351@nixpkgs.nixlore.dev>
References: <106351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106351#issuecomment-775110419
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I poked upstream for a backport in https://github.com/systemd/systemd/pull/18118#issuecomment-775107941, now tracked in https://github.com/systemd/systemd-stable/issues/88. Our patch still is necessary for [247.3](https://github.com/NixOS/nixpkgs/pull/111786)
