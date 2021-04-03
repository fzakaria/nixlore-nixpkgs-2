From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pandas: skip hanging/crashing test
Date: Sat, 03 Apr 2021 09:05:18 +0000
Message-ID: <118029.c812837810@nixpkgs.nixlore.dev>
In-Reply-To: <118029@nixpkgs.nixlore.dev>
References: <118029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118029#issuecomment-812837810
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 is this somehow better on Hydra (before the change)? Apparently the rev-deps ofborg reports (like home-assistant) have been succesfully built on Hydra quite recently.

(looks like most of the rebuilds are just Python things, although there is also naturally sage, but also some other stuff I would not expect to depend on Pandas)
