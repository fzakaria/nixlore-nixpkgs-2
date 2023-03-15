From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: 3.0.8 -> 3.1.0
Date: Wed, 15 Mar 2023 10:07:35 +0000
Message-ID: <221206.c1469715580@nixpkgs.nixlore.dev>
In-Reply-To: <221206@nixpkgs.nixlore.dev>
References: <221206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221206#issuecomment-1469715580
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `ibm-sw-tpm2` fails to build, which is an issue since systemd depend on it through `tpm2-tss`.

My argument for sticking with 3.0.x boils down to "it's an LTS release". Apparently that gives us 1.5 more years to switch to the next minor (or mayor) release.
