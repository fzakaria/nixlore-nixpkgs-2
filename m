From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simpler ZFS/ZED enableMail setup
Date: Sun, 17 Dec 2023 17:30:19 +0000
Message-ID: <132464.c1859231222@nixpkgs.nixlore.dev>
In-Reply-To: <132464@nixpkgs.nixlore.dev>
References: <132464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132464#issuecomment-1859231222
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a PR to use the standard system `sendmail` (which is configured through an email provider module like msmtp or postfix):

https://github.com/NixOS/nixpkgs/pull/275028
