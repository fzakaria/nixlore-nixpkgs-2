From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package k3s-killall.sh script
Date: Fri, 22 Oct 2021 10:30:54 +0000
Message-ID: <98090.c949496824@nixpkgs.nixlore.dev>
In-Reply-To: <98090@nixpkgs.nixlore.dev>
References: <98090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98090#issuecomment-949496824
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is somewhat hard, as it's generated (and contained in) the `install.sh` script.

Could we move parts of this into an `ExecStopPost` phase of the `k3s` unit to replicate the behaviour?
