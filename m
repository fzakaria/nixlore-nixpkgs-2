From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python's pip downloads prebuilt binaries that don't work
Date: Thu, 23 Mar 2023 17:53:43 +0000
Message-ID: <142383.c1481638110@nixpkgs.nixlore.dev>
In-Reply-To: <142383@nixpkgs.nixlore.dev>
References: <142383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142383#issuecomment-1481638110
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `--no-binary :all:` to work, you need to have the build dependencies available, this can be a compiler with other libraries.

Is there a better workaround for this issue?
