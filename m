From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: update deps needed by upstream
Date: Wed, 11 Nov 2020 15:45:22 +0000
Message-ID: <103461.c725497511@nixpkgs.nixlore.dev>
In-Reply-To: <103461@nixpkgs.nixlore.dev>
References: <103461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103461#issuecomment-725497511
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails with `No system or bundled fmt was found`, we have to merge https://github.com/NixOS/nixpkgs/pull/101251 first and add fmt to deps.
