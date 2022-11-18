From: "05nelsonm" <05nelsonm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Sparrow Server
Date: Fri, 18 Nov 2022 16:52:05 +0000
Message-ID: <201784.c1320277785@nixpkgs.nixlore.dev>
In-Reply-To: <201784@nixpkgs.nixlore.dev>
References: <201784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201784#issuecomment-1320277785
X-GitHub-Login: 05nelsonm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set system property `java.awt.headless` to `true` when building.

https://github.com/sparrowwallet/sparrow/blob/011bb86b5f0c4e30df3b224d8f8658b4c52b0bc3/build.gradle#L24
