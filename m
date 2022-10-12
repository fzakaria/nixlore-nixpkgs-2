From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 0.5.10 -> 0.6.0
Date: Wed, 12 Oct 2022 01:56:30 +0000
Message-ID: <195582.r1138334631@nixpkgs.nixlore.dev>
In-Reply-To: <195582@nixpkgs.nixlore.dev>
References: <195582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195582#pullrequestreview-1138334631
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build and test pass on nixOS
configure file changed with the following additional fields
```toml
backend = "imap" # imap, maildir or notmuch
sender = "smtp" # smtp or sendmail
```

Reviewed-by: yanganto <yanganto@users.noreply.github.com>
