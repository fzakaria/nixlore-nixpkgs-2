From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bee and bee-clef systemd units contain unpatched paths
Date: Fri, 19 Feb 2021 16:19:06 +0000
Message-ID: <113697.c782178976@nixpkgs.nixlore.dev>
In-Reply-To: <113697@nixpkgs.nixlore.dev>
References: <113697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113697#issuecomment-782178976
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paulperegud can you tell me the steps that you did and the error that you saw?

it is expected that those files contain /usr/bin stuff because the nix service machinery will generate another service file that customizes the vanilla upstream, and upstream ExecStart/ExecStop are shadowed by it.
