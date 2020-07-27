From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam crashes amdgpu with mesa 20.0.8
Date: Mon, 27 Jul 2020 02:55:15 +0000
Message-ID: <92807.c664092124@nixpkgs.nixlore.dev>
In-Reply-To: <92807@nixpkgs.nixlore.dev>
References: <92807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92807#issuecomment-664092124
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some investigating and fortunately it does seem to be limited to radv, because radv isn't currently built with `--build-id=sha1`.  

My proposed fix is in #93946.
