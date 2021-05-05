From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: Normalize the fetched files to make hashes more stable?
Date: Wed, 05 May 2021 20:18:17 +0000
Message-ID: <121259.c832979239@nixpkgs.nixlore.dev>
In-Reply-To: <121259@nixpkgs.nixlore.dev>
References: <121259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121259#issuecomment-832979239
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I failed to find the exact cargo behavior change, but your idea seems sensible. Or even: 0644 if not executable and 0755 otherwise for everyone (more or less `find . -execdir chmod a+rw '{}' \;`)
