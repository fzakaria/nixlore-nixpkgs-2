From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Mon, 10 Jul 2023 16:25:32 +0000
Message-ID: <238777.c1629300521@nixpkgs.nixlore.dev>
In-Reply-To: <238777@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#issuecomment-1629300521
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build esdm_es without depending on the kernel by including the needed header files. This failed in the modpost phase. The small patch for the kernel is necessary, as it changes entropy hook points inside the kernel, which cannot be done by programming against (internal) kernel APIs.
