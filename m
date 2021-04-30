From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd's nixos module by default returns policykit auth errors
Date: Fri, 30 Apr 2021 06:30:51 +0000
Message-ID: <121121.c829873615@nixpkgs.nixlore.dev>
In-Reply-To: <121121@nixpkgs.nixlore.dev>
References: <121121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121121#issuecomment-829873615
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. I think including the policykit rule and adding pcsclite to system packages in the module is pretty reasonable.

The cupsd and libvirt modules both do something pretty similar already.

The main thing I'm less sure about is whether it merits a new group or not.
