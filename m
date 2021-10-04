From: "sidkshatriya" <sidkshatriya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `erlang` always wants to update to odbc version
Date: Mon, 04 Oct 2021 08:20:49 +0000
Message-ID: <139473.c933255863@nixpkgs.nixlore.dev>
In-Reply-To: <139473@nixpkgs.nixlore.dev>
References: <139473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139473#issuecomment-933255863
X-GitHub-Login: sidkshatriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Thanks for addressing this issue in #139581 --  Sadly, the nix package manager 7 days later is still saying that it will upgrade me from 'erlang-24.0.6' to 'erlang-24.0.6-odbc' if I do `nix-env -u '*' --dry-run`. I'm on the https://nixos.org/channels/nixpkgs-unstable channel. I know there is a sort of time delay between a fix on the repo and when the unstable channel received it but I'm thinking this should be live by now...?
