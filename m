From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: add extraConfig option
Date: Tue, 20 Dec 2022 23:13:09 +0000
Message-ID: <207049.c1360439065@nixpkgs.nixlore.dev>
In-Reply-To: <207049@nixpkgs.nixlore.dev>
References: <207049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207049#issuecomment-1360439065
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the include comes before, you are unable to overwrite options in the global config from that include.

My bad, I misunderstood this

but my point still stands. I don't think having to change things into plain text is elegant enough

> Without adding ordering to the options (is that even possible?), we are breaking this feature of gitconfig.

Maybe we can also accept a list of attrs for `config`, and the list of configs will be concatenated in order
