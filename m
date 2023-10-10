From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: babashka (GraalVM) have broken UTF-8 support
Date: Tue, 10 Oct 2023 08:33:06 +0000
Message-ID: <260161.c1754693213@nixpkgs.nixlore.dev>
In-Reply-To: <260161@nixpkgs.nixlore.dev>
References: <260161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260161#issuecomment-1754693213
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure this is related to this bug in GraalVM upstream: https://github.com/oracle/graal/issues/7502

I am curious if this is affecting projects using GraalVM 21.0.0 vanilla or if not, how is it working and why it is broken in `nixpkgs`.
