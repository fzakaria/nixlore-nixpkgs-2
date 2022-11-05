From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weka: use openjdk11
Date: Sat, 05 Nov 2022 23:39:01 +0000
Message-ID: <199747.c1304666617@nixpkgs.nixlore.dev>
In-Reply-To: <199747@nixpkgs.nixlore.dev>
References: <199747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199747#issuecomment-1304666617
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream seems to use JDK17: https://waikato.github.io/weka-wiki/downloading_weka/

They also promote an alternative JDK based on OpenJDK (Azul Zulu).

But for some reason, OpenJDK 17 crashes at the startup and OpenJDK 11 is working nicely.
