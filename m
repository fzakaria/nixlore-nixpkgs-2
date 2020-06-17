From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbeans: 11.3 -> 12.0
Date: Wed, 17 Jun 2020 19:20:22 +0000
Message-ID: <89492.c645572335@nixpkgs.nixlore.dev>
In-Reply-To: <89492@nixpkgs.nixlore.dev>
References: <89492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89492#issuecomment-645572335
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basically I switched to JDK 11 since it's the latest LTS release.

Fair enough!

> That might break existing installations when using java 8 projects. I guess adding that information in the release notes could make sense?

It seems that this hasn't been done with prior Eclipse or IntelliJ updates, but since it changes the default JDK, seems like adding a short blurb ensures nobody is caught off-guard.
