From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 7.0 -> 7.1
Date: Thu, 01 Jul 2021 19:12:07 +0000
Message-ID: <128882.c872487284@nixpkgs.nixlore.dev>
In-Reply-To: <128882@nixpkgs.nixlore.dev>
References: <128882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128882#issuecomment-872487284
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I downloaded the [official binary distribution](https://gradle.org/releases/) and looked at the version of the included native-platform package files :)

The native platform has a [repository here](https://github.com/gradle/native-platform), which probably can tell you more about its purpose than I could.

It might be possible to be a bit cleverer about [this bit](https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/tools/build-managers/gradle/default.nix#L33-L36) in such a way that it didn’t need to be told about the native version…
