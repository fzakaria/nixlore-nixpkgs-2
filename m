From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: move executables to bin output
Date: Sun, 06 Jun 2021 18:47:42 +0000
Message-ID: <125895.r676893182@nixpkgs.nixlore.dev>
In-Reply-To: <125895@nixpkgs.nixlore.dev>
References: <125895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125895#pullrequestreview-676893182
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

And while at it, I noticed we also refer to the old location in `postInstall` so that needs to be updated. And we will probably want to install `bash-completion` to `bin` as well.
