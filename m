From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] graalvm-ce: 22.3.1 -> 21.0.0
Date: Sat, 20 Jul 2024 15:00:34 +0000
Message-ID: <257433.c2241176008@nixpkgs.nixlore.dev>
In-Reply-To: <257433@nixpkgs.nixlore.dev>
References: <257433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257433#issuecomment-2241176008
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada Sorry for the pinging on an old PR, but I don't know if this was supposed to be an issue...

This PR removed specific versions of graalvm (`graalvm17-ce` for example) and it says that "upstream dropped support to different JDK versions for each GraalVM release". However, this does not seem to be the case. The release calendar (https://www.graalvm.org/release-calendar/) for instance states that graalvm17 and graalvm21 will be updated at least until 2026 and the download page (https://www.graalvm.org/downloads/) lets you download the JDK 17, 21 and 22 versions. Did I misunderstand this?

I'm also asking about this, because I am trying to package `pkl` (#286658), we recently managed to fix the gradle build. However, this package also supports a native build using graalvm, that is much faster. However, it depends specifically on graalvm17. Because of the removal of graalvm17 I am not being able to build the native image through nixpkgs. Assuming I did not misunderstand anything, would it be possible to readd the still supported past graalvm versions? (currenty jdk 17 and 21)
