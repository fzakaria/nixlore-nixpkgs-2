From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minidlna: add startupDelay option
Date: Wed, 03 Mar 2021 18:02:19 +0000
Message-ID: <114581.c789940649@nixpkgs.nixlore.dev>
In-Reply-To: <114581@nixpkgs.nixlore.dev>
References: <114581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114581#issuecomment-789940649
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about using `RequiresMountsFor=` ([ref](https://www.man7.org/linux/man-pages/man5/systemd.unit.5.html)) for this instead?
