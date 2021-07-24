From: "notfed" <notfed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Byobu doesn't work
Date: Sat, 24 Jul 2021 15:38:57 +0000
Message-ID: <131353.c886069730@nixpkgs.nixlore.dev>
In-Reply-To: <131353@nixpkgs.nixlore.dev>
References: <131353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131353#issuecomment-886069730
X-GitHub-Login: notfed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found that I was able to resolve this by populating the `$HOME/.byobu/backend` file with the value `BYOBU_BACKEND=tmux`. OR, setting the environment variable `BYOBU_BACKEND = "tmux"`.

But, the installation as it stands is a trap and by default doesn't work. Can we have it do this by default?
