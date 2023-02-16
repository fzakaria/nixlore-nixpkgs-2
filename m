From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jdk11_webkit: init
Date: Thu, 16 Feb 2023 08:31:01 +0000
Message-ID: <216611.c1432703192@nixpkgs.nixlore.dev>
In-Reply-To: <216611@nixpkgs.nixlore.dev>
References: <216611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216611#issuecomment-1432703192
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somebody on Element suggested using `fetchurl` to get the ZIP and replace it's usage with `file://${icu4c-src}`.

Sadly I don't know Gradle (or any other Java packaging) to know how to replace the lines responsible https://github.com/openjdk/jfx11u/blob/11.0.19%2B0/build.gradle#L3949-L3950
