From: "codablock" <codablock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: init at 2.16.0
Date: Tue, 25 Oct 2022 22:34:13 +0000
Message-ID: <191560.c1291211895@nixpkgs.nixlore.dev>
In-Reply-To: <191560@nixpkgs.nixlore.dev>
References: <191560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191560#issuecomment-1291211895
X-GitHub-Login: codablock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir I wonder why the `patchelf` call is needed on the python3.10 binary? If it's really required, you might also need to run `go mod vendor` before patching as otherwise you won't have the modules copied into the source dir.
