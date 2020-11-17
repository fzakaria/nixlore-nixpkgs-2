From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk11: package is huger than expected
Date: Tue, 17 Nov 2020 16:38:22 +0000
Message-ID: <104038.c729049888@nixpkgs.nixlore.dev>
In-Reply-To: <104038@nixpkgs.nixlore.dev>
References: <104038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104038#issuecomment-729049888
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple `strip lib/*/*.so lib/*.so` should do it than.
