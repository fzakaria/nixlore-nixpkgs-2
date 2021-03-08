From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [azure] boot.growPartition + filesystems.*.autoResize did not grow the partition as expected
Date: Mon, 08 Mar 2021 08:57:07 +0000
Message-ID: <93032.c792592717@nixpkgs.nixlore.dev>
In-Reply-To: <93032@nixpkgs.nixlore.dev>
References: <93032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93032#issuecomment-792592717
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, think #115391 fix your problem. With the changes in PR os disk in azure auto expand to disk size when created or changed.
