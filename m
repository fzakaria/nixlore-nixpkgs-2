From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation doesn't support dot directories as src/srcs/sources
Date: Tue, 07 Feb 2023 22:24:22 +0000
Message-ID: <208615.c1421550113@nixpkgs.nixlore.dev>
In-Reply-To: <208615@nixpkgs.nixlore.dev>
References: <208615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208615#issuecomment-1421550113
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was the smallest **example** I could make. Imagine there's a much a more complicated install and build phase e.g building a jar and an accompanying C++ lib for JNI, generating a systemd service, making a wrapper script, etc.

That would all fail simply because the folder, file, tar, blablabla's name starts with `.`
