From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: init at 31.0.0p1
Date: Mon, 31 May 2021 20:13:41 +0000
Message-ID: <124992.c851667714@nixpkgs.nixlore.dev>
In-Reply-To: <124992@nixpkgs.nixlore.dev>
References: <124992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124992#issuecomment-851667714
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't done any extensive testing yet but while implementing a workaround for fetching the Go modules I've noticed that setting `GOFLAGS = [ "-mod=vendor" ];` is enough and that the Go modules are apparently not required (at least the build succeeds without them).
