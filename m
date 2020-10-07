From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-cjk doesn't include serif fonts
Date: Wed, 07 Oct 2020 18:07:36 +0000
Message-ID: <99940.c705105098@nixpkgs.nixlore.dev>
In-Reply-To: <99940@nixpkgs.nixlore.dev>
References: <99940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99940#issuecomment-705105098
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I recall, the issue with packaging it initially is there was no Super OTC version of the noto serif cjk font available. There still isn't a Super OTC in the repository. There is https://noto-website-2.storage.googleapis.com/pkgs/NotoSerifCJK.ttc.zip from https://www.google.com/get/noto/help/cjk/, but that URL doesn't look stable.

I guess for now you could use `source-han-serif`, it is 99% the same font.
