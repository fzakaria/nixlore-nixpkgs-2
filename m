From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdfstudio change java
Date: Thu, 20 Jan 2022 21:07:55 +0000
Message-ID: <155938.r858799858@nixpkgs.nixlore.dev>
In-Reply-To: <155938@nixpkgs.nixlore.dev>
References: <155938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155938#pullrequestreview-858799858
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since this derivation and `pdfstudioviewer`'s are pretty much the same, you could build them with a generic builder. Much like [`yuzu` does](https://github.com/NixOS/nixpkgs/tree/52d78ef6db9bbd6dd840cd1b67d28759728c1c56/pkgs/misc/emulators/yuzu), although that seems a bit out of scope for this PR.
