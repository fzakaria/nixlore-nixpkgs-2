From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: Respect nixpkgs Python package overrides instead of replacing them
Date: Tue, 24 Nov 2020 15:02:42 +0000
Message-ID: <104161.c733030684@nixpkgs.nixlore.dev>
In-Reply-To: <104161@nixpkgs.nixlore.dev>
References: <104161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104161#issuecomment-733030684
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, my bad. Amusingly I forgot to consider and test the normal case of *not* having any upstream Python `packageOverrides`. I've fixed that now.
