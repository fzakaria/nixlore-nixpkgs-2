From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsx: 1.0.6 -> 1.0.7
Date: Sat, 20 Nov 2021 14:09:19 +0000
Message-ID: <146746.c974655550@nixpkgs.nixlore.dev>
In-Reply-To: <146746@nixpkgs.nixlore.dev>
References: <146746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146746#issuecomment-974655550
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/projectdiscovery/dnsx/blob/v1.0.7/README.md#installation-instructions says this requires go 1.17, shall we use `buildGo117Module` or is it still okay to use `buildGoModule`? (sorry I am not familiar with this package and did not test)
