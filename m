From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.2.475 -> 1.3.450
Date: Sun, 18 Jun 2023 14:59:17 +0000
Message-ID: <228984.c1596176731@nixpkgs.nixlore.dev>
In-Reply-To: <228984@nixpkgs.nixlore.dev>
References: <228984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228984#issuecomment-1596176731
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. There is a hard dependency to pandoc 3.X. In version [2.19.2](https://github.com/jgm/pandoc/blob/2.19.2/data/templates/styles.citations.html) the file does not exists. Since version [3.0](https://github.com/jgm/pandoc/blob/3.0/data/templates/styles.citations.html) it is implemented. 

Already explained [here](https://github.com/NixOS/nixpkgs/pull/228984#issuecomment-1591891697)
