From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Fri, 11 Feb 2022 22:53:20 +0000
Message-ID: <128503.c1036713058@nixpkgs.nixlore.dev>
In-Reply-To: <128503@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#issuecomment-1036713058
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this change may be responsible for [a bug I ran into](https://github.com/NixOS/nixpkgs/pull/159366/commits/16d0b4a69f94adb523da8732b231b0d1738bd713), presumably because the values being prefixed contained a `?` and aren't being escaped properly - other lua packages may be affected too? I don't want to rebuild the world to confirm this though .-.
