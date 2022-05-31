From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot rebuild NixOS with system76 kernel modules
Date: Tue, 31 May 2022 19:55:06 +0000
Message-ID: <175592.c1142583131@nixpkgs.nixlore.dev>
In-Reply-To: <175592@nixpkgs.nixlore.dev>
References: <175592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175592#issuecomment-1142583131
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue on NixOS unstable rebuilding for Linux Latest and Linux Zen. However, I am not seeing this for the stock Linux 5.14.43. Presumably there is a breaking change in the Kernel for the System76 drivers. It appears that a simple version bump will fix the issue.
