From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: Add option to supply the metrics token via file
Date: Sat, 07 Oct 2023 04:40:16 +0000
Message-ID: <259498.c1751597927@nixpkgs.nixlore.dev>
In-Reply-To: <259498@nixpkgs.nixlore.dev>
References: <259498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259498#issuecomment-1751597927
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems perfectly reasonable to me.

There is no freeze in place -- see the schedule here https://github.com/NixOS/nixpkgs/issues/258640 though this kind of change could go in at the very last minute or even be backported, since it's an entirely nonbreaking feature addition. For the same reason, it doesn't really need an entry in the release notes, so I will simply merge. If you wish to advertise it, you can add it later. :)
