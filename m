From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lens: fix filechooser
Date: Tue, 25 Jan 2022 18:58:46 +0000
Message-ID: <156719.c1021508898@nixpkgs.nixlore.dev>
In-Reply-To: <156719@nixpkgs.nixlore.dev>
References: <156719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156719#issuecomment-1021508898
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what was the issue ? (to confirm it fixes it)

Just try add a new cluster, which fill trigger the file open dialog. This is a common problem with gtk3 apps not finding desktop schemas.
