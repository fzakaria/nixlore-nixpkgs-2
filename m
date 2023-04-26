From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efifs: init at 1.9
Date: Wed, 26 Apr 2023 21:07:53 +0000
Message-ID: <181598.c1524047966@nixpkgs.nixlore.dev>
In-Reply-To: <181598@nixpkgs.nixlore.dev>
References: <181598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181598#issuecomment-1524047966
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the comments from @infinisil, I need to add some tests to make sure that these very special drivers are actually working before we can land them.
In my personal testing I managed to show that they work manually by editing `qemu-vm` module in non-upstreamable way. I'll need to come up with a test that would do this better.
