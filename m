From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-oomd has failed start conditions on recent nixos-unstable
Date: Sat, 08 Oct 2022 13:56:06 +0000
Message-ID: <195085.c1272326168@nixpkgs.nixlore.dev>
In-Reply-To: <195085@nixpkgs.nixlore.dev>
References: <195085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195085#issuecomment-1272326168
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if we'd add a check to disable systemd-oom in case of cgroupsv2, what kernel you're running on, and what cgroup hierarchy it mounted as is a decision that needs to happen at runtime, and can't be evaluated statically - there's nothing to be done for nixpkgs.
