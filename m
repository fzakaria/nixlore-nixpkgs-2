From: "twoolie" <twoolie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rich: make `ipywidgets` dependency optional
Date: Mon, 03 May 2021 00:50:35 +0000
Message-ID: <121243.c830974130@nixpkgs.nixlore.dev>
In-Reply-To: <121243@nixpkgs.nixlore.dev>
References: <121243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121243#issuecomment-830974130
X-GitHub-Login: twoolie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh is there any part of the hydra build system that looks at breakages that occur to packages when their optional (default false) dependencies get bumped? Is there no value in keeping this dependency listed such that it can be tracked by later updates?
