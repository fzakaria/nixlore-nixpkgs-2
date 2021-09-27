From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: remove systemd option incompatible with nodejs
Date: Mon, 27 Sep 2021 14:25:53 +0000
Message-ID: <139632.c927927218@nixpkgs.nixlore.dev>
In-Reply-To: <139632@nixpkgs.nixlore.dev>
References: <139632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139632#issuecomment-927927218
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've confirmed that `mkForce`-ing this option to "no" fixes the related issue, so this should be the correct fix. I haven't built exactly this change on the corresponding machine though, sorry. Understand if that's a blocker, but I think there's no danger here, so submitting as-is for now.
