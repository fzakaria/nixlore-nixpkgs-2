From: "iam-cult" <iam-cult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plasma5: 5.22.0 -> 5.23.1
Date: Mon, 25 Oct 2021 15:23:26 +0000
Message-ID: <139657.c951039927@nixpkgs.nixlore.dev>
In-Reply-To: <139657@nixpkgs.nixlore.dev>
References: <139657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139657#issuecomment-951039927
X-GitHub-Login: iam-cult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Wayland clock widget issue is resolved by not declaring any timezone in the system configuration, but it then defaults to UTC.
