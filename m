From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kustomize-sops: "ksops-exec kind is deprecated"
Date: Mon, 30 May 2022 22:33:54 +0000
Message-ID: <175515.c1141518971@nixpkgs.nixlore.dev>
In-Reply-To: <175515@nixpkgs.nixlore.dev>
References: <175515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175515#issuecomment-1141518971
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally didn't notice the change because I always used `ksops-exec` due to the go plugin being basically impossible to use in practice because of version mismatches. I think it would be worth symlinking `ksops-exec` to `ksops` for backwards compatibility's sake. The behaviour will be the same for anyone used to using the exec plugin.
