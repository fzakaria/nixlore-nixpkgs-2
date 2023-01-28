From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: groff date and time registers show to 1980-1-1 1:0:0 when using nix develop
Date: Sat, 28 Jan 2023 14:58:57 +0000
Message-ID: <212239.c1407415740@nixpkgs.nixlore.dev>
In-Reply-To: <212239@nixpkgs.nixlore.dev>
References: <212239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212239#issuecomment-1407415740
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try unsetting the SOURCE_DATE_EPOCH environment variable. It is used to ensure reproducible builds.
