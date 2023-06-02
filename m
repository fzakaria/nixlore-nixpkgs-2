From: "tehwalris" <tehwalris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Fri, 02 Jun 2023 19:37:25 +0000
Message-ID: <232458.c1574222492@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-1574222492
X-GitHub-Login: tehwalris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I've found a separate issue; the `nsys-ui` binary crashes when trying to open a saved profile. I can open a separate issue for this if it makes sense.
> 
> Reproduction below:

I get this same crash. Here's my [Minidump file](https://github.com/NixOS/nixpkgs/files/11638328/f50d3807-396a-4e20-88eca7a6-98e01d72.dmp.gz) and a [plain text version](https://github.com/NixOS/nixpkgs/files/11638323/crashdump.txt)
 of it. I don't understand enough to be sure, but it looks like a crash related to the QT web view.
