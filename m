From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager can't use zpool for storage(cant refresh volume list)
Date: Thu, 21 Apr 2022 21:03:51 +0000
Message-ID: <169387.c1105757520@nixpkgs.nixlore.dev>
In-Reply-To: <169387@nixpkgs.nixlore.dev>
References: <169387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169387#issuecomment-1105757520
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can so far say that the behavior is for me reproducible. Virt-manager can not see the image list and refresh does also not show infos like "Free storage".
If you need a workaround, if you use "Browse Local" and point that to your zvol, you can create the VM.
