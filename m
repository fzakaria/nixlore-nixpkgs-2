From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatext: init at 1.111.0
Date: Sat, 05 Sep 2020 14:51:17 +0000
Message-ID: <97063.c687621465@nixpkgs.nixlore.dev>
In-Reply-To: <97063@nixpkgs.nixlore.dev>
References: <97063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97063#issuecomment-687621465
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so permissions 555 is copy from your dir, which is 555.

Indeed, folder in nix store have 555 permissions. IMHO, It would be good if CudaText would make no assumption about source permissions and force 755 while copying. What do you think?
