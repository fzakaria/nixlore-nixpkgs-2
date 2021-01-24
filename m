From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeApplications attribute is not defined
Date: Sun, 24 Jan 2021 15:00:58 +0000
Message-ID: <110617.c766361694@nixpkgs.nixlore.dev>
In-Reply-To: <110617@nixpkgs.nixlore.dev>
References: <110617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110617#issuecomment-766361694
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to pinpoint this issue to commit b209617ff0a8f26ea1d1fe3716a7fa717a50dd95 merged in https://github.com/NixOS/nixpkgs/pull/102168
There new set `plasma5Packages` is introduced. Using this set applications can be installed as `plasma5Packages.ark` instead of `kdeApplications.ark`.

@FRidh Could you please confirm if this is expected behavior or not?
