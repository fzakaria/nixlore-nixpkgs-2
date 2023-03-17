From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi failure for amdgpu
Date: Fri, 17 Mar 2023 17:38:40 +0000
Message-ID: <221535.c1474186734@nixpkgs.nixlore.dev>
In-Reply-To: <221535@nixpkgs.nixlore.dev>
References: <221535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221535#issuecomment-1474186734
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jnsgruk Yw, this could still be a configuration issue, if packages are taken from different channels and mixed: vainfo/libva from older version, kernel (which includes amdgpu and radeon gl mesa implementation) from newer. Old vainfo would/could fail to detect newer 17 iteration, compaining none found. I am out of ideas at this point.
