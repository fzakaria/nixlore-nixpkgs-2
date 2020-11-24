From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: rename to util-linux
Date: Tue, 24 Nov 2020 15:55:51 +0000
Message-ID: <104776.c733065587@nixpkgs.nixlore.dev>
In-Reply-To: <104776@nixpkgs.nixlore.dev>
References: <104776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104776#issuecomment-733065587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure this large patch should cleanup whitespace for the files which are already messy. Opinions?

If we keep the changes to minimum we maybe can skip staging and go straight to master. With whitespace fixes we could cause a lot of rebuilds if they are in the wrong places.
