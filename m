From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [vmware-guest] Graphical Issues in NixOS as VMware Guest Machine (mostly chromium and vscode)
Date: Wed, 28 Jun 2023 20:01:13 +0000
Message-ID: <239598.c1612024903@nixpkgs.nixlore.dev>
In-Reply-To: <239598@nixpkgs.nixlore.dev>
References: <239598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239598#issuecomment-1612024903
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been experiencing this for about two years now. Disabling gpu acceleration seems to workaround it: ie `code --disable-gpu` for example runs vscode with software rendering and that seems to work fine.
