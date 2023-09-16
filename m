From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod: init at 0.4.1
Date: Sat, 16 Sep 2023 11:59:03 +0000
Message-ID: <251858.c1722214546@nixpkgs.nixlore.dev>
In-Reply-To: <251858@nixpkgs.nixlore.dev>
References: <251858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251858#issuecomment-1722214546
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I checked your version and it is working because the binary is linked statically to the libc. So copying the file in the container works.
