From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 99: libmysofa-1.1: 5 advisories [8.8]
Date: Mon, 15 Mar 2021 20:26:51 +0000
Message-ID: <113464.c799728090@nixpkgs.nixlore.dev>
In-Reply-To: <113464@nixpkgs.nixlore.dev>
References: <113464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113464#issuecomment-799728090
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pamplemousse Welcom! Yes, I have to admit that the whole process is currently under-documented. We're on it. Basically, the usual contribution mechanisms apply. In a nutshell: Vulnerable packages on unstable should be updated if there is a new upstream release available. For the current stable release it depends. Minor updates are ok, but we must be careful not to break compatibility. So it is often helpful to see what other distros are doing and if/what patches are available.

In this specific case everything looks fine so we can close the issue. Check on [Hydra](https://hydra.nixos.org/project/nixos) if your updates have landed in the appropriate branches:

* https://hydra.nixos.org/job/nixos/release-20.09/nixpkgs.libmysofa.x86_64-linux
* https://hydra.nixos.org/job/nixpkgs/trunk/libmysofa.x86_64-linux
