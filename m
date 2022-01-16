From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lziprecover: init at 1.22
Date: Sun, 16 Jan 2022 20:47:37 +0000
Message-ID: <153478.r853752675@nixpkgs.nixlore.dev>
In-Reply-To: <153478@nixpkgs.nixlore.dev>
References: <153478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153478#pullrequestreview-853752675
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds and runs properly.

One message during build though:
```session
testing --reproduce...
warning: skipping --reproduce test: lzip not found or not the right version.
Try 'make LZIP_NAME=<name_of_lzip_executable> check'.
```
You need to pass `lzip` in `checkInputs` in order to run all possible tests during check phase.
