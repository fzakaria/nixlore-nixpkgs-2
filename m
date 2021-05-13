From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxopts: fix darwin build
Date: Thu, 13 May 2021 15:14:02 +0000
Message-ID: <122800.c840629813@nixpkgs.nixlore.dev>
In-Reply-To: <122800@nixpkgs.nixlore.dev>
References: <122800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122800#issuecomment-840629813
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn’t really clear with the quoted output, but everything is compiled with that compiler flag, not just examples.

The conflict is because the source dir contains a file `BUILD`, and the Nix cmake hook tries to create a `build` directory.
