From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snap7: init at 1.4.2
Date: Sat, 18 Jul 2020 09:54:25 +0000
Message-ID: <92880.c660458741@nixpkgs.nixlore.dev>
In-Reply-To: <92880@nixpkgs.nixlore.dev>
References: <92880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92880#issuecomment-660458741
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no you should move it. The goal of multiple outputs is that executables depending on the .so (the $out output) do not bring the headers with them at all (the $dev output).
