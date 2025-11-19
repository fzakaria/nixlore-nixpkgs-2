From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runInLinuxVM: permission deny when trying to copy files from /nix/store to $out
Date: Wed, 19 Nov 2025 15:48:26 +0000
Message-ID: <224889.c3553429664@nixpkgs.nixlore.dev>
In-Reply-To: <224889@nixpkgs.nixlore.dev>
References: <224889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224889#issuecomment-3553429664
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By building the reproducer on commit d6df00fc9e017a689990a4a9374009f2eb818404 at the tip of the `master` branch, I can confirm that the issues is solved.
