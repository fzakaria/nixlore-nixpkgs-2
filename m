From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/noXlibs breaks gtk2 / gtk3 / gtk4
Date: Wed, 15 Sep 2021 04:08:05 +0000
Message-ID: <135810.c919682600@nixpkgs.nixlore.dev>
In-Reply-To: <135810@nixpkgs.nixlore.dev>
References: <135810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135810#issuecomment-919682600
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't fully understand what the bootstrap JDK needs to be able to do. Is this just needed for building OpenJDK?

Yeah the bootstrap jdk (nowerdays called boot jdk) is needed to build the jdk itself. 

see https://github.com/openjdk/jdk17u/blob/master/doc/building.md#boot-jdk-requirements
