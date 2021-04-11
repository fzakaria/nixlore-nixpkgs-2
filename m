From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustracer` fails to build on unstable
Date: Sun, 11 Apr 2021 15:41:02 +0000
Message-ID: <119155.c817327637@nixpkgs.nixlore.dev>
In-Reply-To: <119155@nixpkgs.nixlore.dev>
References: <119155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119155#issuecomment-817327637
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that `rustracer` is pretty heavily dependant on the `rustc` version in `nixpkgs`. In case you want to take care of it - trying out newer rustracer versions should be sufficient to fix the issue :)
