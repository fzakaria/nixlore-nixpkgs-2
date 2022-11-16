From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Wed, 16 Nov 2022 21:40:06 +0000
Message-ID: <199599.c1317703084@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1317703084
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, in a _good_ situation if the set of packages implied by your configuration does not change, you can just rebuild offline and change whatever configs. It is broken from time to time, sometimes leading to complaints. «I should make this command setuid after all» is a localised configuration change, not a change to the packages installed or indirectly used. So it's nicer if this change can be done on the go.
