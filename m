From: "AgathaSorceress" <AgathaSorceress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `element-desktop`: config.json is ignored
Date: Sat, 17 Jun 2023 18:45:31 +0000
Message-ID: <222924.c1595829110@nixpkgs.nixlore.dev>
In-Reply-To: <222924@nixpkgs.nixlore.dev>
References: <222924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222924#issuecomment-1595829110
X-GitHub-Login: AgathaSorceress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just made sure that everything leading up to the file is not a symlink and has correct permissions and then replaced the `config.json` symlink with a normal file (same permissions as the rest of files in `~/.config/Element`); I still get the same default Element where the Labs tab doesn't display any of the hidden-by-default labs settings.

for what it's worth, I'm currently running NixOS 23.05 and not unstable, but the `element-desktop` package seems to be the same either way
