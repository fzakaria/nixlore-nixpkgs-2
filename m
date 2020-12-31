From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Thu, 31 Dec 2020 08:40:40 +0000
Message-ID: <106599.c752890581@nixpkgs.nixlore.dev>
In-Reply-To: <106599@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#issuecomment-752890581
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had this PR starred in my mailbox, but then forgot about it.

> I was recommended to look at python-packages to figure out how to write octave-packages, but with how complex python is, lua-packages was easier to understand

That is fine! `lua-packages` is based on Python as far as I recall, but it doesn't have the legacy that Python has, so that should be OK. 

---

Checking again, it seems lua *is* different. Maybe the clearest example currently is https://github.com/NixOS/nixpkgs/pull/102168
