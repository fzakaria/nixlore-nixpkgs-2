From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: add extraConfig option
Date: Tue, 20 Dec 2022 23:19:52 +0000
Message-ID: <207049.c1360447779@nixpkgs.nixlore.dev>
In-Reply-To: <207049@nixpkgs.nixlore.dev>
References: <207049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207049#issuecomment-1360447779
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we can also accept a list of attrs for config, and the list of configs will be concatenated in order

Ya, that seems much nicer. I wonder if there is some magic function that can be used to make it so existing configs don't need to be rebuilt?
