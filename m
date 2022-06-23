From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: S3 backups fail with "boto" not being found.
Date: Thu, 23 Jun 2022 01:05:20 +0000
Message-ID: <174247.c1163813556@nixpkgs.nixlore.dev>
In-Reply-To: <174247@nixpkgs.nixlore.dev>
References: <174247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174247#issuecomment-1163813556
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boto2 is [EOL](https://github.com/boto/boto/#deprecation-notice) and currently broken:

> error: boto-2.49.0 not supported for interpreter python3.10
