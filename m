From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apptainer Cannot open pixbuf loader module file
Date: Thu, 06 Apr 2023 10:09:58 +0000
Message-ID: <224828.c1498812903@nixpkgs.nixlore.dev>
In-Reply-To: <224828@nixpkgs.nixlore.dev>
References: <224828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224828#issuecomment-1498812903
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```singularity
>   rm -rvf /usr/share/icons/Adwaita
> ```

Why do you delete the icon directory?
Just spent at least two hours `apt search`-ing the packages, `find`-ing the icons and browsing SO, but almost missed out the file-deletion lines in the %post section.

How about trying to comment out some of those file-deleting commands and see if it solves the issue?
