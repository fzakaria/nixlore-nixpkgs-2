From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pdm: init at 1.12.6
Date: Mon, 17 Jan 2022 13:48:27 +0000
Message-ID: <155371.c1014566887@nixpkgs.nixlore.dev>
In-Reply-To: <155371@nixpkgs.nixlore.dev>
References: <155371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155371#issuecomment-1014566887
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this triggers a rebuild of 1579 packages, likely from the `tomlkit` or `pep517` update. I'm guessing those need to go into a PR against `staging`.
