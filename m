From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tintin failing to build on darwin
Date: Wed, 24 Jun 2020 23:44:39 +0000
Message-ID: <90273.c649131159@nixpkgs.nixlore.dev>
In-Reply-To: <90273@nixpkgs.nixlore.dev>
References: <90273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90273#issuecomment-649131159
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks to @alyssais for spotting the obvious, here; it looks like this is about the apple sdk still being at 10.12, while these symbols were introduced in 10.13. 

There was an attempt to update in https://github.com/NixOS/nixpkgs/pull/73744 spurred by the 10.12 URL changing but called off once a new source was found for 10.12
