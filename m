From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: condition python2 behind new withPython argument
Date: Mon, 28 Nov 2022 10:04:01 +0000
Message-ID: <203395.c1328817831@nixpkgs.nixlore.dev>
In-Reply-To: <203395@nixpkgs.nixlore.dev>
References: <203395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203395#issuecomment-1328817831
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder how important the python stuff is in gimp.  The security issues in python2 will get fixed in nixpkgs (probably), so it might be OK to keep it here (by default).
