From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veyon: init at 4.9.6.1
Date: Thu, 05 Oct 2023 20:50:30 +0000
Message-ID: <259236.c1749622189@nixpkgs.nixlore.dev>
In-Reply-To: <259236@nixpkgs.nixlore.dev>
References: <259236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259236#issuecomment-1749622189
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't whether it is an something on my end, but it still complains about the header files and doesn't compile correctly

I wonder what could the problem be...
Could you provide the build logs?

Also, haven't yet got the `systemd` service to auto-start yet, when putting `veyon` into `systemd.packages`. I don't have much experience with `systemd` yet.
Until then, you can just run `veyon-service` in a terminal on the client machine, and `veyon-master` on the manager machine.
