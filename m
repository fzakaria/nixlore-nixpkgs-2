From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openjfx11: 11.0.3+1 -> 11.0.11+1, openjdk{11,12,13,14}: enableJavaFX by default
Date: Wed, 07 Dec 2022 22:19:57 +0000
Message-ID: <204852.c1341667989@nixpkgs.nixlore.dev>
In-Reply-To: <204852@nixpkgs.nixlore.dev>
References: <204852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204852#issuecomment-1341667989
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Afaik since Java 11 JavaFX is not packaged with the jdk/jre anyways. I wonder if it would make more sense remove the inclusion from jdk package as well as it reflects how JavaFX is handled nowadays as a seperated library.

Maybe we should disable by default for all OpenJDK releases them. This also has the advantage of avoiding security issues bought by the WebKit from OpenJFX. Individual derivations can override it.

However, we need to do so in a way that is properly documented in the release notes.
