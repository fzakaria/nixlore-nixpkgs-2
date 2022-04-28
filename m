From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner impure environment
Date: Thu, 28 Apr 2022 12:11:46 +0000
Message-ID: <169812.c1112128085@nixpkgs.nixlore.dev>
In-Reply-To: <169812@nixpkgs.nixlore.dev>
References: <169812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169812#issuecomment-1112128085
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reporting, although I didn't ever have an issue with using the runner with `cargo`.

I cannot recall if there were distinct reasons which explain the current implementation. I'd suggest to just try the `patchelf` approach and open a PR if it works.
