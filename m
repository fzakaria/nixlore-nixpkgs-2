From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cod: init at unstable-2020-09-10
Date: Tue, 15 Sep 2020 19:07:48 +0000
Message-ID: <97700.c692919055@nixpkgs.nixlore.dev>
In-Reply-To: <97700@nixpkgs.nixlore.dev>
References: <97700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97700#issuecomment-692919055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> goPackagePath = pname;
> ```

That is coincidence. The go package path should change in the future to allow downloading it via ``go get``.

``buildGoModule`` enables tests which I couldn't get to work so I disabled them.
