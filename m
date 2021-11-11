From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: unlock for 5.15
Date: Thu, 11 Nov 2021 12:32:36 +0000
Message-ID: <145458.c966265613@nixpkgs.nixlore.dev>
In-Reply-To: <145458@nixpkgs.nixlore.dev>
References: <145458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145458#issuecomment-966265613
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be to change the documentation for the `zfsUnstable` derivation and NixOS option and simply track the `master` branch at all times with no restrictions on kernel compatibility. Truly unstable, so to speak.
