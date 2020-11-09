From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: rewrite using fhs-user-env approach
Date: Mon, 09 Nov 2020 10:21:29 +0000
Message-ID: <103156.c723918226@nixpkgs.nixlore.dev>
In-Reply-To: <103156@nixpkgs.nixlore.dev>
References: <103156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103156#issuecomment-723918226
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the crashes were related to `XDG_DATA_DIRS` missing some stuff. Copied the relevant parts from the old wrapper and it works now.
