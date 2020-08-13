From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueberry: init at 1.3.9
Date: Thu, 13 Aug 2020 14:36:09 +0000
Message-ID: <94819.c673516351@nixpkgs.nixlore.dev>
In-Reply-To: <94819@nixpkgs.nixlore.dev>
References: <94819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94819#issuecomment-673516351
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

propagatedBuildInputs won't do the trick. Either patching the paths, or add it in PATH in the wrapper.
