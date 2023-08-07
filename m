From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea-actions-runner: settings option to configure daemon
Date: Mon, 07 Aug 2023 20:44:15 +0000
Message-ID: <243252.c1668553932@nixpkgs.nixlore.dev>
In-Reply-To: <243252@nixpkgs.nixlore.dev>
References: <243252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243252#issuecomment-1668553932
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange apologies for chatter from the peanut gallery, but found this as i'm on the same path, more or less. runner labels in yaml config can only be used with the unreleased dev version of gitea (1.21), and not the currently released (and currently in nixpkgs-unstable) 1.20, so your request here of moving labels to the config file would break the module entirely at this point. can i suggest revisiting when 1.21 makes it in?
