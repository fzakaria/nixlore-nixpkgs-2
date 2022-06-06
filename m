From: "lxwntr" <lxwntr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sdrangel: 6.18.1 -> 6.20.3
Date: Mon, 06 Jun 2022 17:05:01 +0000
Message-ID: <169078.c1147675028@nixpkgs.nixlore.dev>
In-Reply-To: <169078@nixpkgs.nixlore.dev>
References: <169078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078#issuecomment-1147675028
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@QuantMint I've rebased to a recent master, solved the merge conflict, fixed a compilation error in aptdec (something in cmake or gcc seems to have changed since my original PR) and updated SDRangel to version 6.20.3 - the last before v7.

While I had success with a v7 alpha more than a month ago, now both v7.0.0 and v7.3.1 crash the sdrplay_apiService process when using my SDRPlay device (using the unfree "sdrplay" driver). Version 6.20.3 works for me without problems.

I will look into v7 again when I get around to it.
