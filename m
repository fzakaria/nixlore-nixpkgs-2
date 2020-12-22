From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autogen fail to build outside /nix/store
Date: Tue, 22 Dec 2020 20:53:51 +0000
Message-ID: <106165.c749771020@nixpkgs.nixlore.dev>
In-Reply-To: <106165@nixpkgs.nixlore.dev>
References: <106165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106165#issuecomment-749771020
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: I can confirm that I see the problem when building outside of the sandbox on RHEL. @siscia's PR https://github.com/NixOS/nixpkgs/pull/106758 works for me and looks correct.
