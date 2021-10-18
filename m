From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-daemon systemd unit security
Date: Mon, 18 Oct 2021 13:55:17 +0000
Message-ID: <141991.c945792774@nixpkgs.nixlore.dev>
In-Reply-To: <141991@nixpkgs.nixlore.dev>
References: <141991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141991#issuecomment-945792774
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c Raskin, you are right. In a normal distro, users wont be able install packages. Maybe it is possible start with implying those kind of restrictions. Another idea is restricting the packages that users can install. More, separating system packages from users, deploying user packages as separate. Nevertheless, these are for nix. 

For NixOS, I believe, defining which Capabilities nix-daemon requires, which Socket Families it uses, what kind of Namespace functions it utilizes will carry us to the next step.
