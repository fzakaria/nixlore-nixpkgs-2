From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaultwarden: Insecure permissions of files in state directory
Date: Tue, 28 Jun 2022 06:54:42 +0000
Message-ID: <179415.c1168306791@nixpkgs.nixlore.dev>
In-Reply-To: <179415@nixpkgs.nixlore.dev>
References: <179415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179415#issuecomment-1168306791
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is actually not a major issue as Bitwarden is end-to-end encrypted, so the database dump is useless without the master password. That said, it should be an easy and harmless fix to set it to 0600.
