From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Mon, 11 Mar 2024 19:11:29 +0000
Message-ID: <130882.c1989237028@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-1989237028
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I actually fixed my issue using `sudo alsactl init` the first tine and enabling `sound.enable = true;` to persist it accross boot. Cf https://github.com/NixOS/nixpkgs/issues/294048 for webcam support.
