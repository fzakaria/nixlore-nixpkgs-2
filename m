From: "notfed" <notfed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireplumber service fails to start (nixos-22.05)
Date: Wed, 22 Jun 2022 21:48:51 +0000
Message-ID: <176484.c1163641104@nixpkgs.nixlore.dev>
In-Reply-To: <176484@nixpkgs.nixlore.dev>
References: <176484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176484#issuecomment-1163641104
X-GitHub-Login: notfed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 : I don't know how to cherry-pick from wireplumber; I only recently learned to cherry pick your pull request. I suppose I can wait until the next release. Maybe I should open this as an issue against wireplumber? 

Also, this crash only occurs with `systemWide = true`. Can you offer insight into what this means, so I can best phrase my question? I think the pipewire socket moves to a different location...but what else? Does pipewire and/or wireplumber run as a different user? Anything else?
